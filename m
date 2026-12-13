Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153556;
	b=w3XzEaGDbq1nAWEnFnm2jwuH9U/8Ar4smP8pgQxMGMR8ep51kK68u1fAVxL45L8PcJgp
	 R662pv8zpf0MtPmbMAQ8h9IOp5/UXn8uRyO/xiZy56nHvpCHl17FI1SS3++oBbYgsOIha
	 4XyYZx+EySixMfbTKP22WVSyoo2CJ3aEpC9a5l4HoE10jHtF2z+eLqt660u9NBW/4pXTc
	 0Yea32kTM+0xlUu1wqxKMRFGdDNInW8gNyUMX8soiRViroY2bvOsx7CniJ7EiBKVNfDsl
	 PpRfMRcPjOaJl7y7TO7EF1mI7TfLv9U9Rl0/QLp0Ge4xFc9upX2aoUs/8/kjr6M7tzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=iUkgAJJLE9mb8dAFJFDGlDPGnYzHj35EMa5n9vCuBtXvxjqehJz3eWTS45vw0eTuNhFX
	 THN0jcTGf5COIk+GOZwYHWCIw6jr6ReLE3J8n6gFKmd5FB7ZecxapChzY2LMeUsSh+6H7
	 PA2Wf6bQ+xARp1tKZYAEU1QIKn0aDFq65OBSHydEJIOBMp6U3NzzxRkudJ+w2dfM0UhPn
	 uNKSKvevbbrJOd6UoEudZ7TVnqytVAbSb7WM+b26HOF/Gu47HeopnzUTAu/imqTWAlTFn
	 ehhmvlMXSBYPxu98D5R/jFskdGVmO8GUb6uHFYJqME53b4rMROzOrHBN/Qm/6bUsATw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieUJ6Lyf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB5D606A330;
	Sun, 13 Dec 2026 09:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieUJ6Lyf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797153555;
	b=IhypJhFcT5lsBkz/hUc3xBux4g2R+6LEyeS9jVPmnwUu0jgk5Bq6YbhoBbD84swojHyT
	 4GoLLF+9eZmItaUShIyIjfbL0QY7jb2YyYNoi0SoeGLUpkLyt/uBa7+dlwUuQ/3Lu4S1a
	 V7S2+HHI7bwemr4zmFKiezIhg/+PL5x7NKi+Y/V/aU8qfjUc5OWkjpoB3ATNjnzANC22l
	 8ga1K0m/YMENzcrL9nR1ti6OZDkGt0NrHD9q3Oj80B9fJQYxno8ZltfX8ScFPFlX3Atu/
	 5bk+uPYOGchyHvE6BytYWaJTETuMghBvykSLY64ALjfbOEpNJLMI79YO2EW4A9x5/zA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797153555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=3AUDueIsLMz+KrQNw9c4nPAOBSd6LiE4+Jm9Uj7xfkAaLZjS9451XeDpwxx47FyDgUJt
	 8akwfJFGQCf9QRvrHxzFTilp0fwG90wbnEYHIKS8fjNGLmxZsk0ldhNtYM8xAaCvT1OIC
	 uAxpQy1Rt2UvPgCuB7gohxwZqV7XAo7MJePGxMKYLnMTUa7UeXU4l3LgNaEcBEBD0KHfd
	 XJD7kwkFI7va/lhh7FOX+rRQlxDohpfq6dlMr5+eQOwKESMGkHNsY2jlp5w2N1DcnbgFS
	 ZYCz6c/N+gFk1zaNcJ6rbXFfoBJplg7ci03HkIEXcwsMsM9nZtPi1ZOHQkDK9XWCCHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54D691F01566;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153555;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ieUJ6LyfZjlhTNXF/oawNac4tg88UYv5T5FZyOX/0s71jLDEbdBEcmJoTpy9uqxJk
	 KV83igj5c88R5pbeg39Z6xFiYMMybpXpyZJQTjvGYQtBeGVLJW2z3EhU140HIwNgdY
	 spglyEXSK3oXVt9UjbbkaOkXOzj0FIXi6VC8uqpSIygCwJhi5mXO0ulSO3eh7xix85
	 QOqYbLmMRT27ZFY7J1kj4RO9hfRMw6YrTfVYW2+K+iyT9pVEw09yD6de2y+YGPCPVI
	 oTw7Sg45+H6yAtCkr4JKKMIaJcok0BKs4vejFbYp7Y5Z85MqbtdR3GW2oBjJ2eKdoR
	 hn8fzlHljSJ6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D41065340D;
	Sun, 13 Dec 2026 09:19:14 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 13 Dec 2026 09:19:12 +0000
Subject: [PATCH v3 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-gpio-wdt-enable-gpios-v3-1-bed05f98a94c@wizle.tech>
References: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
In-Reply-To: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Robert Marko <robert.marko@sartura.hr>
Cc: Bartosz Golaszewski <brgl@bgdev.pl>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797153553; l=2781;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=jBQ512czid3QjTRAq9aefRL+Qy2ow3Iea9igclMydYQ=;
 b=ikUzhVAOTno9118/bFQpgEVgr0ojcHocfg0nk3XjPHakeRTrLclvsgIuu4WDCf3TOExwABY3t
 OC/EYXHLsQeDV/Geap/0PU1xqwUjHOVIUyWgn6DNraEAoR+e6nLWyxg
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
resets the system only while those lines are asserted. The TPV706 on
the TP-Link SG2218 switch needs two active-low lines.

Describe them as enable-gpios. They have to stay deasserted until the
watchdog is fed, so a gpio-hog cannot drive them.

The common GPIO consumer schema allows a single enable GPIO; allow two
for linux,wdt-gpio, as it allows more reset GPIOs for mmc-pwrseq-simple.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 .../devicetree/bindings/gpio/gpio-consumer-common.yaml | 18 +++++++++++++++++-
 .../devicetree/bindings/watchdog/linux,wdt-gpio.yaml   |  8 ++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
index fa0148758b4b..3be0412ed230 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
@@ -18,7 +18,6 @@ select: true
 
 properties:
   enable-gpios:
-    maxItems: 1
     description:
       GPIO connected to the enable control pin.
 
@@ -60,5 +59,22 @@ allOf:
       properties:
         reset-gpios:
           maxItems: 1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - linux,wdt-gpio
+      required:
+        - compatible
+    then:
+      properties:
+        enable-gpios:
+          minItems: 1
+          maxItems: 2
+    else:
+      properties:
+        enable-gpios:
+          maxItems: 1
 
 additionalProperties: true
diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
index ae85f1b39206..c56f2f32d2be 100644
--- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
+++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
@@ -18,6 +18,13 @@ properties:
     description: gpio connection to WDT reset pin
     maxItems: 1
 
+  enable-gpios:
+    description:
+      GPIOs that gate the reset output of the watchdog. It resets the system
+      only while all of them are asserted.
+    minItems: 1
+    maxItems: 2
+
   hw_algo:
     description: The algorithm used by the driver.
     oneOf:
@@ -73,6 +80,7 @@ examples:
     watchdog {
         compatible = "linux,wdt-gpio";
         gpios = <&gpio3 9 GPIO_ACTIVE_LOW>;
+        enable-gpios = <&gpio3 10 GPIO_ACTIVE_LOW>, <&gpio3 11 GPIO_ACTIVE_LOW>;
         hw_algo = "toggle";
         hw_margin_ms = <100000>;
         hw-min-interval-ms = <1600>;

-- 
2.39.5


