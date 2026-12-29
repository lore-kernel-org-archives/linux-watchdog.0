Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798616142;
	b=zsMbWE5nc5PF+Ve/DXzhLwgYIAMV7xRMkbjtzY0GhJUkVeyFIDD6BysVKIEHU3gSlkBC
	 ygPaZpWuEWdLo5QhzU6czCYtyCYeJF6ryE2rVnuDs9Lz/SpbTEt4IeVumy82Gf4mIzOmo
	 iLyxEV8ey16eIkR/w8xM+HXxOb2U1FT9mDASEd21awdYKrp7TQcpI3W1WxX4kexrP+eMW
	 3ieM7Oho28n8o91u3b6wOAK/Q6eVqvQrafeDoZnh9DuhQriwf5bk4Hv+t1ri1AXIyjbd0
	 pcSHRwBi7Hb2yrLIJUJVqTbUjc9gLa8qsTLMTkJRyEHXg6Qy7pz+1KyNtOpc+bUm6sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616142;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	b=QjlAzOlqUdT2bUupxHlLjjoOvYBmDF6K8MSi+V3/jHKTBnTk6uGsNlB4Fy4nFmWY/8Lv
	 bc+F2RcBtMOVD/F/xXy8eiwM/4xBVkSzS6Pv1MDI4RjlBTjLaWCiFtj9HnUqGbx5LtXt0
	 +DslEInBQLNhWC4rGrmJIkcoh82KOaWW46iBAEV+yz3Zv62t6mMXNOkwk6zp1o0fAn3XW
	 KsCfjCMY8ZsTA5plavpSemdh86q8R9yaif6tmsm4zeBAi4DYrfvqdM+etR/0jnxxDpT4I
	 uerEKIM/69/LDrQy7ypr6CdazhPL5BzfWHl4L4xyUj6fKiSeFcHCWeEe36qLjfC7fJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ao421UPJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831B1606A31F;
	Wed, 30 Dec 2026 07:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ao421UPJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798616142;
	b=DKuxt+Z+Rqi262ibRZpgqHihwdC6DLii1T4bdPKxmvuUfB+ejD+Cff4OKAT0O2N0ZyWL
	 12nxWfobZ0dhj0nMTrFqozpysq6ye8lBpfdJtX69MQ7pRD3WGNxF9E2jodQwgKppig5j/
	 hZ2pEYudILHW4ov66ACRZltiEZQqKw2pP/S6pFE3hXa9iSpT9lgt0+rZQktjOcCrBo6cd
	 qZjKW1L7jaUdMLh4H+feDi6TPPOUA47hJgEwhYFBuUS1Mm+enmWxbuJOj/deYeGZQp/6F
	 HiwJOSrT8malOUiIQy59wRT0jl0iJpDYx7ZIhSaE+wIOGxeJl2YSMH+1OGbvwNIq7mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798616142;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	b=O2GvDbST2deIiUCp8lD2q99uU9Er5crTjM/33u/bUItB6XE1RytK4bf9F2jB0mpkPD1t
	 ROfb3XAwZ1ohfELtkI+OQMIH9wCXss3MKV/T/4cZ18h5tsat0OweiBaI654SmqlXVym6B
	 1uU5o7VoShIYJ3K4Gw+5qWgu9QjGEeHZkr4xvokmS2CPwg0Cc/r0MT+LI4+iIUCP/h8/2
	 RgTWUvsGu9D3zkDZ0ZuatXSUwJW5A2uRtKCvYvIza7hcH1xRAWAYm/T+Lnx1sqlFEVu8z
	 BhlFu0ZUSGpXS4Wq+TLjspWaKWNn3oPTm+itndVb/Dd3iMYfAWcK55BXSM0NmtmmogA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABC881F000DB;
	Wed, 30 Dec 2026 07:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616142;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ao421UPJBQerLj8vp1hrwsRx3MRL2qsljhxK7y7m4J1kQCFeU6ur8b3wiqDRiDKXf
	 usR/tTPtyVesIqCPmTBfGTIp0ClIazP4qbeXgoYzTF3AyQJbSfMJUhBamlkbmDYyCM
	 41r6e2cMgJ9kAAZ+Up4HChrrkBWbFnvcOWS2db8m1rEZt3FbwrqStY0K2ygeDAfi6C
	 YefZ5REbpYQZiN14AyJQkVbotHUmy5C3bbKWpqMZFiLO5sg185FqRF9KITwAmbh5gw
	 EZZsgpxlU1gq6hgm6qJjGx6HcvlRYaJzcCcIOGeCb2QNw5VQyB+ODOK/QJH4zedu64
	 QF6E7hDOs/M5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3660958A30;
	Wed, 30 Dec 2026 07:35:41 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 29 Dec 2026 22:11:50 +0000
Subject: [PATCH v6 1/2] dt-bindings: watchdog: gpio: Describe reset-enable
 GPIOs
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
Message-Id: <20261229-gpio-wdt-enable-gpios-v6-1-7a3db5772973@wizle.tech>
References: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
In-Reply-To: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798616138; l=1583;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=7keWO9xFgj0KZrpWw2Vep0ILsA9gZydDKjr6wz9e3nQ=;
 b=RYfDbwAQseE6jsBr7quSvTK5ZZEIltSlmw65MP/XTQJ8kiPQDTW9CP7ZRrN51yN/JWKvRfWm0
 Fk27uC2YhRnCZole/5++5kJ5dKDv0G2dGTWAe1dNdTLNdPjQ0qMo2pU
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

Describe them as reset-enable-gpios. They have to stay deasserted until
the watchdog is fed, so a gpio-hog cannot drive them.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
index ae85f1b39..20e85121e 100644
--- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
+++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
@@ -18,6 +18,13 @@ properties:
     description: gpio connection to WDT reset pin
     maxItems: 1
 
+  reset-enable-gpios:
+    description:
+      GPIOs that gate the reset output of the watchdog. It resets the system
+      only while all of them are asserted.
+    minItems: 1
+    maxItems: 2
+
   hw_algo:
     description: The algorithm used by the driver.
     oneOf:
@@ -73,6 +80,8 @@ examples:
     watchdog {
         compatible = "linux,wdt-gpio";
         gpios = <&gpio3 9 GPIO_ACTIVE_LOW>;
+        reset-enable-gpios = <&gpio3 10 GPIO_ACTIVE_LOW>,
+                             <&gpio3 11 GPIO_ACTIVE_LOW>;
         hw_algo = "toggle";
         hw_margin_ms = <100000>;
         hw-min-interval-ms = <1600>;

-- 
2.47.3


