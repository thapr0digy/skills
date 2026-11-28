# polish-review

A skill that judges every page of an app the way a picky user does on a phone: does the first glance answer the page's question, or does it make you read?

It flags noise, not wrong data: explanations under obvious labels, values said twice, chip and border overuse, code font in headings, wrapping, colour where nothing is wrong, orphan buttons and debug-looking text, and long sentences where a fact line would do.

## Use

Ask Claude to "be hyper-critical about every page", "find screens that are too busy", or "review the app for polish". The skill:

1. captures every route (and open drawers, menus, folds) at 390x844 and 1280x900, dark and light;
2. scores each page 1-5 for calm and names its noise;
3. sketches before/after designs for pages scoring 3 or less;
4. lists patterns that repeat across pages, each with a design rule and a UI check to keep it fixed;
5. groups the fixes into at most 6 phases, worst and most-used pages first.

Nothing is built during the review.
