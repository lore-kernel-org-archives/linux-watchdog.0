Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309262;
	b=RkoKKXRMvUCrqYgimYdfF0vtM5FU2ehqVbx8df1EphS5y0PVyzKTJKbB/E9XJyK64TeR
	 TdnTPkHvWSiViFcDQjRz9QRbdsbtRNpao97I+ndFfMuCFy38HKQRzBbDE0uTmvIdlbs/c
	 UN2jk4CTrtfUhJanQUiTWTEUfk1UOdls7FM56l51br+Z6Fr9fZ7rsQ/Pi9NYtrFo1aHXm
	 jhy0S42wyf9RlNtJfWW6oIXTEeaazjsaDerb4NbA+JstvPnfM5o2jze9rRN3/RIwuD4dg
	 uSpU7tUAvi15aJ7GLNmnA5Q4m5z3CnIW1cIOqEjmm2TVbCigsyKXQmO4zyWwjAGrmxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=G+Gm2N4HrUBHzidYQSiRTz57e03HJNGjZvpp//4tuAUhWJO8ub9cLzC1fDodJPCMUxGP
	 OsFpj3OTJmI7pMOovqjhdt8SBz1wECDfiXoXLu793ElSm+Ue8O2T5xScRvtIMh0wghDGF
	 XXpxQnsRHtDtRBI3LRbjz/Oheb/UWreCc4SFfypNYA7KWrQzrUqD3OS2WOGzJdIuZ9JY4
	 0hBgagX1wzH3IN7gXB+isD+na5XPhkSkgfcV3f6SkVaQ8S+hVqPSojuwGuSVtSp4jyFV5
	 ARJx9mfSYl3CTfAGfKD2aFYPYLpqcRzDixLzRUKF5FfB0lGxEboixPW8xlvc3D5kB2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfKoYO2v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DFE606A31D;
	Tue, 15 Dec 2026 04:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfKoYO2v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797309262;
	b=MQvywstRa61pOskKiMxHwHpIxXeaI7UFFrWCAcXNG4uFlltJLEom8Tq8J38/ctFtQFGc
	 Qbyf+NFbNwKzYT9yp1YA9DatBnl5PsRK56lmXLwido1e7Mff04aPXrHNIrXtdQjTH2r8O
	 qsQKuNgExtQjqV0atoHNLwitRO6WJZWu0M7AM882gWxAjA3LcMH8ybQpB4cZ14r4KXiKC
	 HWRMkdYkWkbk9x02JM7tN5fR9XMmbzMi+agfQrRxLS6lktLX8Ms4avuqp5u1Ps/UD9w5C
	 jNAYTsOBli+9DWKHiaNY+NC3al0u8FJrvTtKzgeh2p4oDFwuTxa7eAFfGmCkDxSeyIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=I+l32ebK/pGLZKzXRXG+6P+r4Gj19/R/TyPoAU+FvmFGEGuZpzU8RmMff7dfVTKsDtru
	 pfP5ykiy9RPvHp+ZAZYwbgRhwLJQCOWBlUaWVVuuWa2jYrYJkQ2MKlcQArLkY4eCthDQu
	 MJeuXBEE5Aiw2nYxv61Ii0XIQLrJccRGqJv9LrWJWcY8/cqBLsLlmm+BGJhIIPfvgYMyl
	 i8dQEOpeMK7Bd0TYJOvww2s4gwSDvBHzouclBIUFZQZ3DtAbqb1/FAmSRhy++NG6dM9Kr
	 JQF+X0nQcepp/toyZ43yr+N/W+8AaVxpgwo4Tn2l+4y1NVnxrNITSf7MRn4lFfEf5NQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5A111F01564;
	Tue, 15 Dec 2026 04:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309262;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GfKoYO2vI0DhQutqEXg6mlbgYCotiCgOlnBVEV7k3Q5C0eaUu5S6kwgCBSyFU0P9Q
	 FqGqmDqlyfVqYTlszeCP01b72w1ykqB7keEqnv78v5HXZD5EZT3dcbxDJljXuJVwns
	 Vae6QRBFSDjiaGpLW4YA4vBL0dV54/OJFQe5TQ9Jv2ctWJaluM7D5Pb9YKoQnsdHJ/
	 15HEu2cYs/iz5M6kT1O7KQasD2XgfoKnzE91CoEoIMvqX4BDtbZLQ3v34vON0HhUK+
	 sbJ6YmvSz0F8+xL26W7LW2nweVe6bZzlEaaruMlhFGDqH1iw7zbWgq0XWd9B/6+ED7
	 TaATWpILSckKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B37C53F7B;
	Tue, 15 Dec 2026 04:34:21 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 15 Dec 2026 04:34:19 +0000
Subject: [PATCH v4 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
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
Message-Id: <20261215-gpio-wdt-enable-gpios-v4-1-864dc3536a14@wizle.tech>
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
In-Reply-To: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797309259; l=2781;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=jBQ512czid3QjTRAq9aefRL+Qy2ow3Iea9igclMydYQ=;
 b=jklkAbbODTtK5zsAfBGgS71ZYxNjPmqpBDtFCdJPTIEn2FlValw95OegxOxditrkdE1sKmTGh
 ZgV3yZeuRZgCIL1+GgUWg8rdFUEzI5UKlA9/ukDwCK9h8ISA9xd2qeP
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


