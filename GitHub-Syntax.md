This document is for help on GitHub flavour markdown, on the wiki and for use
in issues, comments and source documentation.

- Wiki names dont carry abbreviations. Iow. filename for Bats HOWTO, is
  Bats-Howto.

- Also Bats was capitalized as a name by the original developer, not an
  abbreviation.

- See also [[GitHub Issue Labels]].

### Comments

```markdown
[//]: # "Here are some comment styles for you, using the opaque part of a URI-ref"
[//]: # "to store comments as references with unused reference ID's."
[//]: # (Compatible with online github at least)
[//]: # (test test test)
```

This text has the comment-lines like above after this paragraph.

[//]: # "Here are some comment styles for you, using the opaque part of a URI-ref"
[//]: # "to store comments as references with unused reference ID's."
[//]: # "Compatible with online github at least"
[//]: # (test test test)

No additional lines are added, since GitHub seems to be fine. And many parsers
as well. Other characters fior references or quotation may work, but not with
very cross-platform results. The safest is to use '//' and see what quotes work,
starting with ``"`` and don't add empty comments. Add lines then if needed.

See [this stackoverflow][1] and the [babelmark markdown comparison][2] for the
above stanza.

[1]: https://stackoverflow.com/questions/4823468/comments-in-markdown
[2]: http://johnmacfarlane.net/babelmark2/?text=%60%60%60markdown%0A%5B%2F%2F%5D%3A+%23+%22Here+are+some+comment+styles+for+you%2C+using+the+opaque+part+of+a+URI-ref%22%0A%5B%2F%2F%5D%3A+%23+%22to+store+comments+as+references+with+unused+reference+ID%27s.%22%0A%5B%2F%2F%5D%3A+%23+(Compatible+with+online+github+at+least)%0A%5B%2F%2F%5D%3A+%23+(test+test+test)%0A%60%60%60%0A%0AThis+text+has+the+comment-lines+like+above+after+this+paragraph.%0A%0A%5B%2F%2F%5D%3A+%23+%22Here+are+some+comment+styles+for+you%2C+using+the+opaque+part+of+a+URI-ref%22%0A%5B%2F%2F%5D%3A+%23+%22to+store+comments+as+references+with+unused+reference+ID%27s.%22%0A%5B%2F%2F%5D%3A+%23+%22Compatible+with+online+github+at+least%22%0A%5B%2F%2F%5D%3A+%23+(test+test+test)
