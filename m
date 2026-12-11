Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009490;
	b=kCYuPOtTWBhOIuEwuM/l+vSTMXsIe1PsCLoZYDj+G2UjmwnLNnl7dn83rPbwVX5ZmRiV
	 FOtltEozMVcjp0BPbI6qKZHIVTYFENEjA2O5dCM8q24E60WCw0YY21rCxpkRazXTJ6c0y
	 5EqM2jKnNjaG09PpXbFTLoxC2UjiTcpJrEnIEYW6slecZJ4PVil2mEO9BF97bFMJGo+nj
	 n393LnnDU+g7XgNa9RDlumDTKuXSGS1VI5muvQBSB3Q2roKzDF4UPcF6FPFrXjL/8eGkR
	 op327IjWmFrTBwDOn34clj0FQLDBp0F4Op09obFbCWwbyCM4GA2L1zz9Twy271xqMpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009490;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=RSwePRGPJ05XtG4TpFWb5qn11MCE/nyTyq0z9z4Eh1dRc1BcxllZQb91tZpzMJmOmXxD
	 B+gkOvZVnabr5dnwZ0gjnTokrH2DZySYHALcJjqEc8oF3jc8dJgsvw7UhRTjwCQ5DVHQF
	 7yHt5gpglxsxsR0O+ZaDx6EuQeRpWY9ZxnfLBmzYaZDZs5ox1pvX33FIL47RD2jenwKbn
	 AtW7TNIlW5E3d6I9Oarb7U6rZIS9dmjLwZJo2KGiPBOxXqPEUHKhs4K7OFvhVPX4UwHd5
	 3A6kiINbDegRkq3+bugJ1cNJF+lrGbKOmyTARLPvlNiPIhdRET/pG1hQbV4YGqlZj/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uv5mDw5E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A91C606A33F;
	Fri, 11 Dec 2026 17:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uv5mDw5E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009490;
	b=IunYToGVtbwGsMZI0el2sz0tkbbUe0Z9HeryLQRssxYNPaK0uBm2gVA1Fq2biKJUSVqA
	 BgoB6KgutFPvaXymMePF+IEQgCDpVhDAZ7fnSd7TpRfsAxTA5Hbk6MsIU3ILh9cK/TTsa
	 HpEyyx4HfQZqMLQUNs8rpd0gF9yXH6lXCFKP1Y7uCB6hhmxpQm1arP/3Uuw04AQs+LYYE
	 ScPDZkKtxuUf37qy6YNuudXrJ5zRFA1LA15AzvZmfjvhEMplvYeu9TnWYoEhntfiHgM0f
	 R60vsUrIT7JLl2KX9wq032EfubSoIwTa8vWdLpOoSua4pQv298AoHTaMepedcIpP53A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009490;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	b=wR4hZY87QahCdgbR8mwF43x5ZJEa3X8AEjIdOQhY673NiU6J2iBFOrgv9K0vnWRI0FYs
	 ndPbPy2YfDhlj/e4C7dp4YR1sp/DAXAzWVems60MnarWBCSZrDSR9BKBzziB+pd7WjpLb
	 NbZwSvvlffAogBRgUzO77CcqzApTSrvhIOjwrJY8TjVuJZBNMTfCfppRsrK5qSrWas+TO
	 NIv1mMXaLBOl3IGQgfepHe+nNO0HP1veyZrvpsWDHJJdKxUf9nj5vCHG7MNnkRdXpwUc7
	 CVKj0Rq08qD64t7SAGD0FOKTeN3xUsI+kSELoethScBxdBg8stWRoUpR6Pcse6aOf1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 534E21F01566;
	Fri, 11 Dec 2026 17:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009490;
	bh=/1Nga5EpDV+DsUScDpO0L3ZsWw3aK8Z+qcPrCCzlOSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Uv5mDw5Ey2Qa3fHa4OWEDg02zSJGU/gjpD+7gZ8E5FwL/NFjwb1lyElGpQHq2nTbZ
	 QHdQnJoOp+6wLwnh2I1B+cKNlOYomwrD4s8aY3OhBbJg6iwXYxEc8la50QdjFcB/R3
	 RlEqsS08zo71Lobvl9nWo0q5nP0OIHWUvInLw7y03s8Whum3QGgNSX44OzRQatA7/y
	 Q6A5wLwSFBcYhKAAw2WQS9HNJZa5/zpA4xMlL5lx6GiqApL9lGfmyk/22YvFMJ5lyU
	 2CYUusUnr5e6Z1NI3GwPzUPphowcVZQm2zGRfIQWlGZvdRh8bhzrdUWGdXHscTxf4G
	 lsdr5XRBcY3Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3BDA5293C;
	Fri, 11 Dec 2026 17:18:08 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 17:18:06 +0000
Subject: [PATCH v2 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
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
Message-Id: <20261211-gpio-wdt-enable-gpios-v2-1-1062e1611115@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009487; l=2781;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=jBQ512czid3QjTRAq9aefRL+Qy2ow3Iea9igclMydYQ=;
 b=sdrBwZgYZ6d3OMTlwacEMNAy64Gjx+UhgpN1fd2rGPTlo031eZCivlkjgW4EG0/m6WWCm3MWO
 d49K+JMMpUVBX5AdTshOoqFixPXEz+/i21gb+e8Eul5Ix5DSNgT2098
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


