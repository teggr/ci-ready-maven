---
title: mvn-ding
description: Desktop notifications and sounds when a Maven build finishes.
order: 12
slug: mvn-ding
name: mvn-ding
category: Static Analysis
type: Maven Plugin
mavenCoordinates: dev.omatheusmesmo:mvn-ding
lastRelease: "0.1.0"
learnMoreText: mvn-ding on GitHub
learnMoreHref: https://github.com/omatheusmesmo/mvn-ding
tags:
  - Developer Experience
  - Notifications
  - Maven Extension
dateAdded: 2026-12-08
---

mvn-ding is a Maven core extension that sends desktop notifications with sound when a build finishes. It distinguishes successful, failed, and optionally slow builds, helping developers return to long-running builds without watching the terminal. It supports Linux, macOS, and Windows, and disables desktop delivery by default for detected coding agents while retaining terminal output for failures and slow builds. It requires Java 17 or later, Maven 3.10 or later, and a desktop notification service.

## Code Example

```xml
<!-- .mvn/extensions.xml -->
<extensions>
    <extension>
        <groupId>dev.omatheusmesmo</groupId>
        <artifactId>mvn-ding</artifactId>
        <version>0.1.0</version>
    </extension>
</extensions>
```
