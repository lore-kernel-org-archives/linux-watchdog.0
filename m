Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000541;
	b=L4a1wtBQcn+qGsAkrTaevpXm854jsGJtEquhLqTKWHKLONV1bKINm0lzfGk5QpZqpfrd
	 Hk6H9/E9Q87Hbljt7+WJF4yXaeDzccL5g9k4oO3epX/+WJVK7CXfJjZXvonszMI31F0Fj
	 AFpwi9lbJvQRGtCE6e4uBTPOTUhPilRCGBYHq+RLDAU5F+sBL1HGxeFmFyRD2o5uzLDY7
	 Ly9zT/F1cGiRyURznimBUgRZ3+Efoq2w0aDK1iPA75C8TnVGZZruiQf3Y75Z8M1v9593y
	 L5pRYxalB1sFQTmAXWzjDIvnjaWM9lhxcW+tz5pcSG/mjCqR8kmly+dCkOrqFBBxiCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000541;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kr1ksqO3jXzmstP9rCW5g7z+u7U2TCo1MkzShwLPEtc=;
	b=grP6Vh3RIS7egmJThR2O9NhNOXOxfq+W5CD3A9XQKGwUzk58xA7knvF8HTHQgK4pVxKO
	 0d9QfziKft6UPa0zSDeT059IOfm0rjTFzPeRu5iy8bT4UkMLzMMjt9fSw4iaW2/dWIc4H
	 6LlxeROPbrV6ZOD0uRwAXRMqRjQ35TvNrGum4pVFEpj8XDoxV1UjAmQl40OSh1r/vkp5g
	 OK/krGjWTD8qAVMhtpfiTJGuysIFEju5/X1a3yx8cpXTfYucg+iHE0d05D0XuHQD0j/rZ
	 Lh0nL4r8zBxa40/0tfvfn4S+dkhfSbJVaegEVG+dRTtL7hc+XpigkZyKnFzPLZa/OFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED9XBEVP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C681B606A31A;
	Fri, 11 Dec 2026 14:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED9XBEVP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000541;
	b=RX1dXy4W5y6yMO/tsqdtyhQActeTN0dZ+GjsBXUUu/blyIJboU3eCgE4fAuZLARYAvfe
	 sU5LT+RqZIxn9851uiRzqDkMNum9885XiBhBckiNunSPwu0hz2zq1ZT3+F+zlAddJmldE
	 GI3V8XoEhmOv/Ig5kltcYD5DyyFBVCBlANEttkX8cZkIzpBzq1yo05P8M6O3IZNiuBqq4
	 Nfa1tMI5Amimo5WUFBWKfKTwZonr/MiCpGN4P+FpiEpTmhvpQVWJFfiFoy6fwC9mXQYub
	 zc6Sd2XwfDnRCIqs+RR718aOhUCXfCYNUD6zqgPoAPm5yQDTjOQ8ROEJNhQwZEaI1Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kr1ksqO3jXzmstP9rCW5g7z+u7U2TCo1MkzShwLPEtc=;
	b=1Zq4xD2GBVMGsX9wWmdyq9RrMT1Y8QpV8gf9WkFuk/LVa93bHV07R1P/qeKt54qAsukK
	 4BsWbACsMT/KTH/3FbNSCfn6C38Iwc98lJglR33u7L7PnR3e+ut0xr3X1LWHDQ0iQHzVW
	 rJuqPm77WHBiEqPda7Jh2jx6jlDg9rJyNWzS6aIIP+k5gCLnwL0JRHK0M5F4Rm1jj10aW
	 xWe/+f1rCkNKtibEouAzs/WWDt0k5lZUNW/CalaN9ScPzCUS1qABDIYeZej5teknQOl+K
	 tc4wnqG/AClpA7YNpW8lbEVCh5bbDBzEs/YA8mQ0ykAMTvGkC1EpsDbE3NozrcD+3JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B3AA1F01564;
	Fri, 11 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000541;
	bh=kr1ksqO3jXzmstP9rCW5g7z+u7U2TCo1MkzShwLPEtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ED9XBEVPH3M2KgpgyLb/Ggmu4Fg+h3QaNFDT9ab4+k8FlSJBKb0bYwB8FROCmOdpx
	 B1GuHixqyI7VRbuv7xF8qGpoKw6yoHtQ03Jz8q0zRLpwwozOEU42zLxpo3ILISjiHH
	 pkb4QPcBdqpAwV+11pBigZpAKR0USbUkTNjtPF25MmYnFdBa4W2V15Jsgl+riPpuv2
	 Pksb9fVJPvoLoExCRcD/pfShN+8QinDiCbVab5PmMzeXcwflEJ57ECw8U+/D8rHA7I
	 kATYXNFnoHohgf7oFebKf1bzs3HKFkLqy5otsjV2PejjOPQPTUl/FpNFDyHkuxoTnu
	 AV54eumUZ3HCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8924252895;
	Fri, 11 Dec 2026 14:49:00 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 14:48:51 +0000
Subject: [PATCH 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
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
Message-Id: <20261211-gpio-wdt-enable-gpios-v1-1-6b5ff55f5b0d@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797000539; l=1255;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=UdQPodfwyzHrCkvJXWsjSSzHePninp56CjueawdciwE=;
 b=ID2K/sxACt4Jly04X6xAc5QT4g/fDdAH0UBi04bzwcrJg3P6M6Y/MCkzKN1x9orWUSCnS64N0
 VM8sa/zm2kSA5zIpnBe1LQ72Jw3fQd9Qc6+0KeSCZCcUP+XOsEYMN4h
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

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
index ae85f1b39206..d5975e973ada 100644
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

-- 
2.39.5


