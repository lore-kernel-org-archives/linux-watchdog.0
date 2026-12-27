Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369464;
	b=JQJ5Nw7ElRIDwV+fLL2aitkVa0HYIvxh5NMOl/zAFzOcMxd1ZeW+MsG5M0ss3xVrvkFT
	 KRUwt3/IZdciMFFaY+l8SANrjBccpDYhu8TFc3GvLT/WW95OlqZc3nQqbBFGhAA1pLkTp
	 N0ReR5Jdme2O7Jiw2OTafHiYt5ZmxZC9bLJVho44MH6yTRDEXGMhCjRv+MFsyKjo7RIea
	 Wgz8ztVdcS+gKRz2tkpIAQwNoFreCee+xgp353OlpiRjiWhSkSD2/giAMJin1OXSngvpb
	 rZxfL8deoSs5INgFN3H8AcSY3dmUmgOuZon2clrfROB0ds0Gn7Nfjw8S70toldP9w7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369464;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	b=H8xFsMaIIuFmIq13bKuI9uqwJwCU6MaGAbLj1zD29G0pdp19lKl1rEULp3bGnPzZMHR3
	 3SaAKqith9tyZud1NugmDX/dkiiVLFAkbHbjl2RdiLk9UfJx7oIJUy/bODb/b0bPtrAsZ
	 i4lPSfx7V23NXVIlDWU/j15VrelysmgqJ0qctiVF0VK8Gxd0KwP8Saf34auStI4oQsmkJ
	 0HtOof3j5zHnUnqpUWaeEPbkQMKnPp0QN4I2DVZQhxgjGvONLP1oybfmqYCohAElFnIvx
	 DvwIfIl7N0iyAkHI2I5fZFJELCcQdyp4X//Ts2ER4kyAvSnx1jfC6M7Nbbf1DUASRxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKdPuD6L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C3606A31A;
	Sun, 27 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKdPuD6L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798369463;
	b=2iEyR7s3rZRgNdWkpksO3Vp7IHrNGXiktgnlWjAl47QOpzJxm0kpx/OF3P6/8lMtpum1
	 vCFwXz9sxyTHOE2oRIBbJhCGXmIdMKTUvcUSr5gBxi8HI1KLnu+U0r0kincjzX0JenJ0h
	 qUb6sQepWU5pVkrBgjJTQNK+pv4rmGEupSs4ESXHMSw1Cc/fiC2OL818lAIs2UU1HfYWq
	 sw2YijgfQk4YjYetU4AkfAm8hJ0W0Zoy0glzDDfPOUxLI6Ptab0VXDpQpFnSe49+Diae+
	 EuvBBQ09Ww/SdWCPHiDIUQ+A3hWb8JFlClvfdz2CdVmdT985YnkrO64XeYtBEanAjJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798369463;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	b=yFqetez5dHyWkXZh4x3SIfL5TSHxaUizIjo1naKQPfbbfLzgRaFoS3bB/3VmQP7VjXZP
	 UwUc3PkagPFRjt7gHG6klgYGjozwcoMJ2SpRd7MHUgFGzy5tkKZ3KS3EihrwS30i2rtLq
	 +C3fEb3nJNAZFHASJxyqh4i+oefVBjjmj0pDKFSvktpPyz8yO0ozFzzIwCF1xP2ELDwOp
	 7k66lqpsvfQ1zhWJdIYea7ATi736GRfPjWpVgR8RxWbPOaOflIh/WHy3YEueyByZRPNqc
	 1jVBLrslxqnKk5W2KAdsOTIfug5gO4CbsEs5J9LjTu/UwGjgwpgtacHELXHgCOZ6SeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 57DF01F000DA;
	Sun, 27 Dec 2026 11:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798369463;
	bh=pMf5rYVh6cV7thNmYVqNG9fH637Pg8ZNeN9qf6ZcXoE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fKdPuD6LlYxY+b2pXA2E5eocTzkJgS/f405vgot5nqYRpX3nNuflLNVbzmLm+Zw/e
	 dQ9u5wm5KSPdCPLKQuc1p1+05le45c9AseEWyzI00lLnGW3pAiaLe304Wsx8xBvxRn
	 xo3yWpM7uWDbHqFX++X9IuogXfjMMiDz/PrDDgf7czw68+aNp8vA9rJtNINyiiNu6A
	 7HKVh85hhNVGbeGSkuc1Ah/iOKwVUIHO6JD9b1asWFiiWxXeZuTAKW4cAQ0fmRBPwk
	 KxGXXKyuEP+aGEJbJRZ81Fuy/NlK85RQvB3sVqO8YRbuYjt9dFdS32tMDXw52q36Zu
	 6QNGmKsIObtzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBCF55804F;
	Sun, 27 Dec 2026 11:04:22 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 27 Dec 2026 11:03:16 +0000
Subject: [PATCH v5 1/2] dt-bindings: watchdog: gpio: Describe reset-enable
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
Message-Id: <20261227-gpio-wdt-enable-gpios-v5-1-d9a0f9182e78@wizle.tech>
References: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
In-Reply-To: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798369461; l=1583;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=7keWO9xFgj0KZrpWw2Vep0ILsA9gZydDKjr6wz9e3nQ=;
 b=cqrop6LnFhZN7jldikQTFm8W77YAnwDN0/UWFjPVifhKbZm2Ml0tZaXX/UeVDliKEczf884+y
 XTxo11OtTFFApFR2djyho9i3wBBnworqAEAEGkAH5vl4B8IW36OeLY0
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


