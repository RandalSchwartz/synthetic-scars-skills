## 2. Testing Isolation

To avoid compiler or path-resolution conflicts during test discovery, **never** run tests by passing subpaths from the repository root.

* **Rule**: Always execute tests from within their respective subdirectory/package folder.
* **Rationale**: Running from the root causes test runners to scan build output folders recursively, compiling cached test files from other targets/environments and causing compilation/symbol conflicts.
