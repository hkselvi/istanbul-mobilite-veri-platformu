[90m┌─────────────────────────────────────┐
│┌───────────────────────────────────┐│
││         HTTPFS HTTP Stats         ││
││                                   ││
││            in: 3.9 KiB            ││
││            out: 0 bytes           ││
││              #HEAD: 0             ││
││              #GET: 1              ││
││              #PUT: 0              ││
││              #POST: 0             ││
││             #DELETE: 0            ││
││            #OPTIONS: 0            ││
│└───────────────────────────────────┘│
└─────────────────────────────────────┘
[00m[90m╭─ [00m[1mSummary[00m[90m ──────────╮
[00m[90m│ [00m[90mTotal Time: [00m[90m[00m0.529s[90m │
[00m[90m│ [00m[90mData Read: [00m[90m[00m47.2 MB[90m │
[00m[90m╰────────────────────╯
[00m[90m╭──────────────────────────────────────────────────╮[00m[90m
[00m[90m│ [00m[1m[35mUngrouped Aggregate[00m[90m               [00m1 row[90m · [00m10.0ms[90m │[00m[90m
[00m[90m│ [00m[1mProjection[00m[90m                    [00m468,667 rows[90m · [00m[90m0µs[00m[90m │[00m[90m
[00m[90m╰─────────────────────────┒┎───────────────────────╯[00m[90m
[00m[90m╭─ [00m[1m[32mTable Scan[00m[90m ────────────┚┖───────────────────────╮[00m[90m
[00m[90m│ [00m[90mFunction: [00mICEBERG_SCAN[90m                           │[00m[90m
[00m[90m│ [00m[90mProjections: [00mnumber_of_passage[90m                   │[00m[90m
[00m[90m│ [00m[90mFilters: [00mline_name = 'M2'[90m                        │[00m[90m
[00m[90m│ [00m[90mTotal Files Read: [00m4[90m                              │[00m[90m
[00m[90m│ [00m[90mFilename(s):[00m[90m                                     │[00m[90m
[00m[90m│ [00mfile:///workspaces/istanbul-mobilite-veri-platf…[90m │[00m[90m
[00m[90m│ [00mfile:///workspaces/istanbul-mobilite-veri-platf…[90m │[00m[90m
[00m[90m│ [00mfile:///workspaces/istanbul-mobilite-veri-platf…[90m │[00m[90m
[00m[90m│ [00mfile:///workspaces/istanbul-mobilite-veri-platf…[90m │[00m[90m
[00m[90m│ [00m[90mRow Groups Scanned: [00m36 / 36[90m                      │[00m[90m
[00m[90m│ [00m468,667 rows[90m                             [00m[1m[31m630.0ms[00m[90m │[00m[90m
[00m[90m╰──────────────────────────────────────────────────╯[00m[90m
[00m
[90m
type .last to show the full tree, .web to open it in a browser
[00m