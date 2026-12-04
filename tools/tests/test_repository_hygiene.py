import unittest

from tools.check_repository_hygiene import markdown_prose


class MarkdownFenceTests(unittest.TestCase):
    def test_literal_links_stay_inside_the_matching_fence(self):
        visible = '[source](notes.md)\n'
        for marker in ('`', '~'):
            with self.subTest(marker=marker):
                opener = marker * 4
                text = (
                    f'{visible}  {opener}text\n'
                    '[quoted](missing.md)\n'
                    f'{marker * 3}\n'
                    f'{opener}still inside\n'
                    '[also quoted](missing.md)\n'
                    f' {marker * 5}\n{visible}'
                )
                self.assertEqual(markdown_prose(text), visible + '\n' + visible)

    def test_unclosed_fence_extends_to_end_of_file(self):
        self.assertEqual(markdown_prose('before\n```text\n[quoted](missing.md)'), 'before\n\n')
