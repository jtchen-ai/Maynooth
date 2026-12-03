6.2 What are the advantages and disadvantages of proxy pattern?

**Advantages of the Proxy Pattern:**
1. **Control Over Access:** Proxies enable control over object access, allowing for security and monitoring.
2. **Lazy Initialization:** Proxies can defer object creation until it's actually needed, improving performance.
3. **Remote Access:** Useful for interacting with objects in different locations, as in distributed systems.
4. **Caching:** Proxies can cache data, reducing redundant calls to the real object and improving performance.

**Disadvantages of the Proxy Pattern:**
1. **Complexity:** May add unnecessary complexity to code.
2. **Overhead:** Can introduce additional overhead, especially in remote access scenarios.
3. **Maintenance:** Changes to the real object may require updates to multiple proxy classes.
4. **Reduced Performance:** While it can improve performance, proxies can also add performance overhead due to indirection.