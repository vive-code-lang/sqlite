# Contributing to the Vive SQLite integration

The [project guide](README.md) describes the checked connection and statement
operations and the libsqlite3 provider.

This repository owns the application code and its tests. Report problems with
the statement library, clients or provider in the
[SQLite integration issue tracker](https://github.com/vive-code-lang/sqlite/issues).

The compiler and standard library come from the
[Vive language repository](https://github.com/vive-code-lang/vive), pinned at
`deps/vive`. For a compiler failure, share a small example in the
[Vive issue tracker](https://github.com/vive-code-lang/vive/issues). Land the
fix in the language repository, then advance the pin here and test the
affected caller.

## Verify the public operation

Exercise the public connection and statement operations against libsqlite3.
Check the returned values, the errors visible to the caller and which operation
owns the connection or statement after each result. Describe the behavior of the
checked Vive clients and the work performed by libsqlite3.

Keep the owning guide and its runnable example with a behavior change. State
which inputs the operation accepts, what it returns on success or refusal and
where it calls host code. For measurements, record the source revisions, build
configuration, workload and hardware. Keep dated evidence tied to the revision
that produced it.

## Publish a change

Coordinate overlapping paths before editing. Keep temporary builds and separate
upstream checkouts in scratch directories or `.research-cache/`. Keep
credentials and private coordination outside the checkout.

Use a Conventional Commit for one logical change, including the relevant test
and guide. Review the staged files and their sizes. Preserve contributor
attribution and applicable notices under the [project license](LICENSE).
