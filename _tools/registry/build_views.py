#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""build_views.py - THE OWNER'S BUILD in one command: write every generated view from its records, then check (step 52b).

Two files of this repository are GENERATED VIEWS. Nobody edits them by hand, and no pull request contains them:

  _SOURCE_DISPOSITION/verbatim_redaction_register.csv                  from the redaction pieces         (assemble_redaction_register.py)
  _SOURCE_DISPOSITION_REGISTER.md                                      from the disposition records      (assemble_disposition_register.py)

Since step 52c (December 2026) the item registry has no generated view in git: the two registry workbooks and the
registry snapshot left the repository. This build checks the registry records and writes the READING WORKBOOK
__Registry_view.xlsx at the repository root (assemble_registry.py --export). The reading workbook is a copy to read:
git ignores it, nobody commits it, and no script reads it.

"The owner's build" means this tool, run by the owner on the branch main after pull requests were merged.

Usage (Python 3.9 or later, standard library only; run it from anywhere, it works on the repository that holds it):
  python3 _tools/registry/build_views.py                    assemble the two views, write the reading workbook, then run every check
  python3 _tools/registry/build_views.py --sources DIR      the same, and verify the private originals in DIR, the folder of
                                                            Evo-Trait-Data-sources (it must hold _SOURCES_ROOT.md)
  python3 _tools/registry/build_views.py --check            write nothing; run only the checks (add --sources DIR for the private ones)
  option: --any-branch    run although the branch is not main (a session uses it to see the views in its working copy;
                          it then restores the two views before its commit and never commits them)

What the default mode runs, in this order. It stops at the first step that fails, after that step's own message:
  1  assemble_registry.py --export                  (validates the registry records; writes the reading workbook)
  2  assemble_redaction_register.py                 (with --private DIR when --sources DIR is given)
  3  assemble_disposition_register.py
  4  assemble_registry.py --check                   (the records again, and the public TSV files against the records)
  5  assemble_redaction_register.py --check
  6  assemble_disposition_register.py --check
  7  _checks/check_no_publisher_files.py            (with --private DIR when --sources DIR is given)
  8  with --sources DIR, when make_manifest.py of that folder has the option --allow-pending:
     make_manifest.py --root DIR --public <this repository> --check --allow-pending
Then it lists the generated views that differ from git (when the folder is a git checkout) and prints the git add and
git commit lines for them. With --sources DIR it also prints the two command lines that build MANIFEST.csv of the
sources repository. It runs neither: this tool NEVER commits, NEVER pushes and never writes into the sources folder.

--check runs steps 4 to 8 only (step 5 with --private DIR when --sources DIR is given) and writes nothing.

Branch: in a git checkout the tool refuses (exit 2) unless the branch is main or --any-branch is given.
A folder that is not a git checkout has no branch; the tool runs there and says so.

Exit status: 0 everything passed; 1 a step failed (its message is above the last lines); 2 wrong call or refused.
"""
import argparse
import os
import shlex
import subprocess
import sys
import time

VIEWS = ['_SOURCE_DISPOSITION/verbatim_redaction_register.csv', '_SOURCE_DISPOSITION_REGISTER.md']
READING_WORKBOOK = '__Registry_view.xlsx'          # written by step 1; ignored by git; never committed
TOOLS = ['_tools/registry/assemble_registry.py', '_tools/registry/assemble_redaction_register.py',
         '_tools/registry/assemble_disposition_register.py', '_checks/check_no_publisher_files.py']
COMMIT_MESSAGE = 'Build: generated views (redaction register, disposition register)'


def say(text=''):
    sys.stdout.write(text + '\n')
    sys.stdout.flush()


def branch_of(root):
    """('none', '') no git checkout; ('branch', name); ('detached', '') no branch; ('unknown', '') HEAD unreadable."""
    dot = os.path.join(root, '.git')
    if not os.path.lexists(dot):
        return 'none', ''
    try:
        if os.path.isfile(dot):                                   # a linked work tree: ".git" is a file "gitdir: <path>"
            with open(dot, encoding='utf-8') as f:
                line = f.readline().strip()
            if not line.startswith('gitdir:'):
                return 'unknown', ''
            dot = os.path.normpath(os.path.join(root, line[len('gitdir:'):].strip()))
        with open(os.path.join(dot, 'HEAD'), encoding='utf-8') as f:
            head = f.readline().strip()
    except (OSError, UnicodeDecodeError):
        return 'unknown', ''
    if head.startswith('ref: refs/heads/'):
        return 'branch', head[len('ref: refs/heads/'):]
    return 'detached', ''


def run_step(number, total, label, command, cwd):
    say('--- step %d of %d: %s' % (number, total, label))
    env = dict(os.environ)
    env['PYTHONDONTWRITEBYTECODE'] = '1'
    started = time.time()
    try:
        code = subprocess.call(command, cwd=cwd, env=env)
    except OSError as exc:
        say('build_views: could not start this step: %s' % exc)
        code = 127
    say('    exit %d (%.1f s)' % (code, time.time() - started))
    return code


def git_lines(root, *args):
    try:
        p = subprocess.run(['git', '-C', root] + list(args), stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
    except OSError:
        return None
    if p.returncode != 0:
        return None
    return [l for l in p.stdout.decode('utf-8', 'replace').split('\n') if l.strip()]


def main(argv):
    ap = argparse.ArgumentParser(prog='build_views.py', description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--check', action='store_true', help='write nothing; run only the checks')
    ap.add_argument('--sources', metavar='DIR', help='the folder of Evo-Trait-Data-sources (holds _SOURCES_ROOT.md)')
    ap.add_argument('--any-branch', action='store_true', help='run although the branch is not main')
    args = ap.parse_args(argv[1:])

    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    missing = [t for t in TOOLS if not os.path.isfile(os.path.join(root, *t.split('/')))]
    if missing:
        say('build_views: REFUSED. This repository does not hold: %s' % ', '.join(missing))
        say('             (it is from before step 52b, or this file is not in _tools/registry/ of the repository).')
        return 2
    sources = None
    if args.sources is not None:
        sources = os.path.abspath(args.sources)
        if not os.path.isdir(sources) or not os.path.isfile(os.path.join(sources, '_SOURCES_ROOT.md')):
            say('build_views: REFUSED. --sources %s is not the folder of Evo-Trait-Data-sources (no _SOURCES_ROOT.md there).'
                % args.sources)
            return 2
    kind, name = branch_of(root)
    if kind == 'none':
        say('build_views: %s is not a git checkout: no branch to test, and no list of differences at the end.' % root)
    elif kind == 'branch' and name == 'main':
        say('build_views: branch main.')
    elif args.any_branch:
        say('build_views: %s; running because --any-branch was given. Do NOT commit a generated view from here.'
            % ('branch %s' % name if kind == 'branch' else 'not on a branch'))
    else:
        say('build_views: REFUSED. %s. The owner\'s build runs on main.'
            % ('The branch is %s, not main' % name if kind == 'branch' else 'The checkout is not on a branch'))
        say('             A session that wants to see the views in its working copy gives --any-branch,')
        say('             restores the two generated views before its commit, and never commits them.')
        return 2

    py = sys.executable or 'python3'
    reg = os.path.join(root, '_tools', 'registry')
    private = ['--private', sources] if sources else []
    steps = []
    if not args.check:
        steps.append(('assemble_registry.py --export', [py, os.path.join(reg, 'assemble_registry.py'), '--export']))
        steps.append(('assemble_redaction_register.py' + (' --private DIR' if sources else ''),
                      [py, os.path.join(reg, 'assemble_redaction_register.py')] + private))
        steps.append(('assemble_disposition_register.py', [py, os.path.join(reg, 'assemble_disposition_register.py')]))
    steps.append(('assemble_registry.py --check', [py, os.path.join(reg, 'assemble_registry.py'), '--check']))
    steps.append(('assemble_redaction_register.py --check' + (' --private DIR' if sources and args.check else ''),
                  [py, os.path.join(reg, 'assemble_redaction_register.py'), '--check'] + (private if args.check else [])))
    steps.append(('assemble_disposition_register.py --check',
                  [py, os.path.join(reg, 'assemble_disposition_register.py'), '--check']))
    steps.append(('_checks/check_no_publisher_files.py' + (' --private DIR' if sources else ''),
                  [py, os.path.join(root, '_checks', 'check_no_publisher_files.py')] + private))
    manifest_tool = None
    manifest_note = ''
    if sources:
        manifest_tool = os.path.join(sources, 'make_manifest.py')
        if not os.path.isfile(manifest_tool):
            manifest_note = 'the sources folder has no make_manifest.py: its check was not run.'
            manifest_tool = None
        else:
            with open(manifest_tool, encoding='utf-8', errors='replace') as f:
                has_option = '--allow-pending' in f.read()
            if has_option:
                steps.append(('make_manifest.py --root DIR --public <this repository> --check --allow-pending',
                              [py, manifest_tool, '--root', sources, '--public', root, '--check', '--allow-pending']))
            else:
                manifest_note = ('make_manifest.py of the sources folder has no option --allow-pending (it is from before '
                                 'step 52b): its check was not run.')

    say('build_views: %s on %s' % ('checks only, nothing is written' if args.check else 'the owner\'s build', root))
    for i, (label, command) in enumerate(steps):
        code = run_step(i + 1, len(steps), label, command, root)
        if code != 0:
            say('')
            say('build_views: STOPPED at step %d of %d (%s), exit %d. Its message is above.' % (i + 1, len(steps), label, code))
            if not args.check and i >= 1:
                say('             Views written by the steps before it stay as written; correct the cause and run the build again.')
            return 1
    say('')
    if manifest_note:
        say('build_views: NOTE: ' + manifest_note)
    if args.check:
        say('build_views: all %d checks passed. Nothing was written.' % len(steps))
        return 0
    say('build_views: the two views were assembled, the reading workbook was written and all checks passed (%d steps).'
        % len(steps))
    say('build_views: %s at the root is a copy to read. git ignores it: never commit it.' % READING_WORKBOOK)

    if kind != 'none':
        lines = git_lines(root, 'status', '--porcelain', '--untracked-files=all', '--', *VIEWS)
        if lines is None:
            say('build_views: git could not be asked which views differ (is git installed?). Look with: git status --short')
        else:
            differ = [v for v in VIEWS if any(l[3:].strip().strip('"') == v for l in lines)]
            if not differ:
                say('build_views: no generated view differs from git: nothing to commit.')
            else:
                say('build_views: %d generated view(s) differ from git:' % len(differ))
                for v in differ:
                    say('    ' + v)
                say('To commit them (this tool does not; check the list first):')
                say('    git add -- ' + ' '.join(shlex.quote(v) for v in differ))
                say('    git commit -m ' + shlex.quote(COMMIT_MESSAGE))
            others = git_lines(root, 'status', '--porcelain', '--untracked-files=all')
            if others is not None:
                n_other = len([l for l in others if l[3:].strip().strip('"') not in VIEWS])
                if n_other:
                    say('build_views: NOTE: %d other path(s) differ from git; they are not generated views and are not part '
                        'of the build commit.' % n_other)
            if kind != 'branch' or name != 'main':
                say('build_views: this is not main: do NOT commit a generated view. Restore them before your commit:')
                say('    git restore -- ' + ' '.join(shlex.quote(v) for v in VIEWS))
    if sources:
        q = shlex.quote
        tool = os.path.join(sources, 'make_manifest.py')
        say('')
        say('To build MANIFEST.csv of the sources repository (this tool does not run these; run them in %s,' % sources)
        say('on its branch main, clean and pulled; go on only when the second command ends with OK, then commit MANIFEST.csv alone):')
        say('    python3 %s --root %s --public %s --write' % (q(tool), q(sources), q(root)))
        say('    python3 %s --root %s --public %s --check' % (q(tool), q(sources), q(root)))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
