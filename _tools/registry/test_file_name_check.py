#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""test_file_name_check.py - tests of the file-name checks of assemble_registry.py (step 54, 27 December 2026).

    python3 _tools/registry/test_file_name_check.py

Python 3.8 or later, standard library only. Every test builds a small made-up repository in a temporary folder.
The last test reads the real repository (the folder that holds this file) and writes nothing.
"""
import sys
sys.dont_write_bytecode = True
import os
import shutil
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import assemble_registry as A          # noqa: E402

CITATION = 'Test, A., & Other, B. (2001). A made-up title. Journal, 1, 1-2. https://doi.org/10.1234/abc'


def record(item_number, citation=CITATION, sequence=''):
    v = dict((h, '') for h in A.STORED_HEADERS)
    v[A.H_CITATION] = citation
    v[A.H_SEQUENCE] = sequence
    v[A.H_ITEM_NUMBER] = item_number
    v.update(A.derive_names(citation, sequence, '', item_number))
    return v


class Case(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix='stemcheck_')
        os.makedirs(os.path.join(self.root, '_tools', 'registry'))
        os.makedirs(os.path.join(self.root, '_SOURCE_DISPOSITION'))
        self.put(A.DISPOSITION, A.disposition_bytes([]))
        self.put(A.LEGACY, A.legacy_bytes({}))

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def put(self, rel, data=b'x\n'):
        full = os.path.join(self.root, *rel.split('/'))
        os.makedirs(os.path.dirname(full), exist_ok=True)
        with open(full, 'wb') as fh:
            fh.write(data)

    def item(self, folder, stem, item_number, files=('.R', '.csv')):
        v = record(item_number)
        self.put('%s/reference_tables/%s_registry.csv' % (folder, stem), A.record_bytes('main', v))
        for e in files:
            self.put('%s/%s%s' % (folder, stem, e))
        return v

    def exceptions(self, rows):
        text = A.csv_text([A.NAME_EXCEPTION_COLUMNS] + rows)
        self.put(A.NAME_EXCEPTIONS, text.encode('utf-8'))

    def errors(self):
        return A.validate(A.collect(self.root))[0]

    def test_exact_stem_passes(self):
        self.item('Test_Other_2001', 'Test_Other_2001_TABLE1', 'TABLE1')
        self.assertEqual(self.errors(), [])

    def test_other_letter_case_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'TABLE1')
        errors = self.errors()
        self.assertEqual(sum(1 for e in errors if 'FILE STEM' in e), 1)        # the record
        self.assertEqual(sum(1 for e in errors if 'FILE CASE' in e), 3)        # its three files
        self.assertEqual(len(errors), 4)
        self.assertTrue(all('Test_Other_2001_TABLE1' in e for e in errors))

    def test_one_underscore_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other2001_Table1', 'Table1')
        self.assertTrue(any('FILE STEM' in e for e in self.errors()))

    def test_listed_exception_passes(self):
        self.item('Test_Other_2001', 'Test_Other2001_Table1', 'Table1')
        self.exceptions([['stem', 'Test_Other_2001/reference_tables/Test_Other2001_Table1_registry.csv',
                          'Test_Other_2001_Table1', 'Test_Other2001_Table1', 'made-up reason']])
        self.assertEqual(self.errors(), [])

    def test_exception_with_wrong_stem_does_not_help(self):
        self.item('Test_Other_2001', 'Test_Other2001_Table1', 'Table1')
        self.exceptions([['stem', 'Test_Other_2001/reference_tables/Test_Other2001_Table1_registry.csv',
                          'Test_Other_2001_Table1', 'Test_Other_2001_table1', 'made-up reason']])
        errors = self.errors()
        self.assertTrue(any('FILE STEM' in e for e in errors))
        self.assertTrue(any('no longer applies' in e for e in errors))

    def test_exception_that_no_longer_applies_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.exceptions([['stem', 'Test_Other_2001/reference_tables/Test_Other_2001_Table1_registry.csv',
                          'Test_Other_2001_Table1', 'Test_Other_2001_Table1', 'made-up reason']])
        errors = self.errors()
        self.assertEqual(len(errors), 1)
        self.assertIn('no longer applies', errors[0])

    def test_exception_without_reason_is_refused(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.exceptions([['stem', 'Test_Other_2001/reference_tables/Test_Other_2001_Table1_registry.csv',
                          'Test_Other_2001_Table1', 'Test_Other_2001_Table1', ' ']])
        self.assertTrue(any('reason is empty' in e for e in self.errors()))

    def test_side_file_in_other_letter_case_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table4', 'Table4')
        self.put('Test_Other_2001/Test_Other_2001_TABLE4_snapshot.xlsx')
        errors = self.errors()
        self.assertEqual(len(errors), 1)
        self.assertIn('FILE CASE', errors[0])

    def test_side_file_in_reference_tables_is_checked(self):
        self.item('Test_Other_2001', 'Test_Other_2001_ResultsText', 'Results Text')
        self.put('Test_Other_2001/reference_tables/Test_Other_2001_Resultstext_definitions.csv')
        self.assertTrue(any('FILE CASE' in e for e in self.errors()))

    def test_two_items_whose_names_start_alike_do_not_disturb_each_other(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.item('Test_Other_2001', 'Test_Other_2001_Table10', 'Table10')
        self.put('Test_Other_2001/Test_Other_2001_Table10_snapshot.csv')
        self.assertEqual(self.errors(), [])

    def test_files_of_a_listed_exception_are_not_a_case_problem(self):
        self.item('Test_Other_2001', 'Test_Other2001_Table1', 'Table1', files=('.R', '.csv', '_snapshot.csv'))
        self.exceptions([['stem', 'Test_Other_2001/reference_tables/Test_Other2001_Table1_registry.csv',
                          'Test_Other_2001_Table1', 'Test_Other2001_Table1', 'made-up reason']])
        self.assertEqual(self.errors(), [])

    def test_readme_named_item_md_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.put('Test_Other_2001/Test_Other_2001_Table1.md')
        errors = self.errors()
        self.assertEqual(len(errors), 1)
        self.assertIn('README FORM', errors[0])

    def test_readme_named_item_underscore_readme_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.put('Test_Other_2001/Test_Other_2001_Table1_README.md')
        self.assertTrue(any('README FORM' in e for e in self.errors()))

    def test_readme_with_an_extra_word_is_allowed(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1', files=('.R', '.csv', '.README.md'))
        self.put('Test_Other_2001/Test_Other_2001_Table1_paper.README.md')
        self.put('Test_Other_2001/Test_Other_2001_NOTE.md')
        self.assertEqual(self.errors(), [])

    def test_definitions_beside_the_script_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.put('Test_Other_2001/Test_Other_2001_Table1_definitions.csv')
        errors = self.errors()
        self.assertEqual(len(errors), 1)
        self.assertIn('DEFINITIONS PLACE', errors[0])

    def test_definitions_in_reference_tables_and_paper_level_file_pass(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.put('Test_Other_2001/reference_tables/Test_Other_2001_Table1_definitions.csv')
        self.put('Test_Other_2001/Test_Other_2001_definitions.csv')          # one file for the whole paper
        self.assertEqual(self.errors(), [])

    def test_listed_file_passes_and_a_stale_line_is_an_error(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.put('Test_Other_2001/Test_Other_2001_Table1_definitions.csv')
        self.exceptions([['file', 'Test_Other_2001/Test_Other_2001_Table1_definitions.csv', 'Test_Other_2001_Table1',
                          '', 'made-up reason']])
        self.assertEqual(self.errors(), [])
        os.remove(os.path.join(self.root, 'Test_Other_2001', 'Test_Other_2001_Table1_definitions.csv'))
        errors = self.errors()
        self.assertEqual(len(errors), 1)
        self.assertIn('no longer applies', errors[0])

    def test_wrong_kind_or_columns_are_refused(self):
        self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        self.exceptions([['other', 'x', 'y', '', 'made-up reason']])
        self.assertTrue(any('kind is' in e for e in self.errors()))
        self.exceptions([['file', 'x', 'y', 'a stem', 'made-up reason']])
        self.assertTrue(any('file_stem is filled' in e for e in self.errors()))

    def test_legacy_list_stays_empty(self):
        v = self.item('Test_Other_2001', 'Test_Other_2001_Table1', 'Table1')
        line = dict((c, '') for c in A.LEGACY_COLUMNS)
        line.update(item_name=v[A.H_NAME], registry_table='main', kind='x', stored_item_name=v[A.H_NAME],
                    stored_item_encoded=v[A.H_ENC], reason='made-up', status='made-up')
        self.put(A.LEGACY, A.legacy_bytes({v[A.H_NAME]: line}))
        self.assertTrue(any('stays empty' in e for e in self.errors()))

    def test_hyphen_and_dot_stay_in_the_item_name(self):
        self.assertEqual(record('ENIGMA-CaseControls-CortSurf')[A.H_NAME], 'Test_Other_2001_ENIGMA-CaseControls-CortSurf')
        self.assertEqual(record('Table3.1a')[A.H_NAME], 'Test_Other_2001_Table3.1a')
        self.assertEqual(record('Results Text')[A.H_NAME], 'Test_Other_2001_ResultsText')

    def test_the_real_repository_passes(self):
        root = A.default_root()
        if not os.path.isfile(os.path.join(root, '_PUBLIC_ROOT.md')):
            self.skipTest('not inside the repository')
        reg = A.collect(root)
        errors, notices = A.validate(reg)
        self.assertEqual(errors, [])
        self.assertEqual(reg.legacy, {})
        for d in reg.name_exceptions.values():
            self.assertTrue(d['reason'].strip())


if __name__ == '__main__':
    unittest.main(verbosity=1)
