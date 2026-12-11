Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000542;
	b=0DXg5lbVio2QHIiJLj8nB3kriSAOjA3VMvibgOlW03Tq3onIbfN35pMAMbRxJnhI0cDi
	 mZ+aTqDBb13xBgY0CRVxpWRFkUCZDaldSFGLHUae+PXxVd5P3GHpekexJPfqEglZht9P8
	 WrSV7woRoJHFGeqUhBv3LewvXMgdf2yFFqTuC3Ei9AcPRLjn263UpvJYSHx3mqP8uJuzP
	 iBNs7KKY83N8/UsUhaTCI6maaCWubaRkNGYXXL5GsC+bazlUTgmZvQd8PkjMJTW+r6hTN
	 9E/tymy5EoVO0vsabq39WZsqD7yn0IXTPRiD+MDPzIku6f0+duork9AlXtdX3ByFBzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000542;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	b=RNkbP44KX+wMbr3VkoX/nUppiIXGKWMfGbQHJLi+pmntJj9tuBduaaqa3JYC9ke0Qkeb
	 +PxSvX0KBGS2LZMEg11/vELoMGbjen8bDNoY8R1OA0RBOP6qvGgbso57sgyAwYHdB7xWv
	 taJUBSS3ZqHDyhu172ngQsdpPnQRYEr2CAXgRbL7E50HChqRZ8SZgo2CVhnwlS06Tqi9b
	 xPVczTSi5hX1ch6yYETdKBd9QpgPdtu5P92CXnUXKsdVW1gyJi4a76CuQCEMph+Xr5ImR
	 RcVdAb0qklG4yjHfXIyWrml7f/WAh5TY0WQJTVtgEgPtL5bPscVZl1Wc/OjX6JjHZ4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk2j8a9A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10614606A32F;
	Fri, 11 Dec 2026 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk2j8a9A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000541;
	b=d2EJjadJQHaXSeGKo9R+0KV8anoU6BfaMRuDfxN9IK8lqilp3MUdzqs8q1aD+0SkFDvm
	 2hQskqurhXlTGHeNRcLizHmScapHXAXmcBpq0ZwKhtf6NzGCs41wJHC6W2wEeAEjSpbnU
	 lKAAENuixE8kyVK/QZtQIB7NSHFi/YCjlUIc8+3KWfgC2qnQzT8dXT9mOBaJd02BlSGKi
	 +wN4yIwke8oFwTkVBXXODNodj4yufy9sIaeoWaDID518/BxJAE1/6/PWi4LXi74qWiG8l
	 JtrxPVYFmBUOz+Aq4rLZaniOOQuqhKh7blHDYpvh4HOzRbCn/GT+s6HMTF8MZkbdz0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	b=olPx1WbGO69Xz8+ylPlBAo/dK3vijTUT22Vauq6Be1n3viCNRGE40lQ1iFiCnfe7zQcT
	 FI4bRvLCmQKYfbZkqf00ty9jAiYsK6+5xDrm4muCMIag5DaTnM6haxjQrqV5PIYp2G+MZ
	 3rtSBjDIvZWsXPPfwYoq5fsUgZ6nGFR9pl69EN3tlWLIc8nXpA0YWWq89p3aULIO2ivvl
	 X7LxXpA63A5k9U+H32Z07HFuHoX7lOpUFX9bxzNoMGHUfFJt1uM4Xun/EJomQTZ8YfGER
	 QIcyTGP8nkExhUk63LoGgWvyhyZTEmOFKCVuifMowBXh3k7Q2jWyJ9mMRMkOlfVFRLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 37E431F01565;
	Fri, 11 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000541;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jk2j8a9AOTzxkAVSyqpl83n01f6u05c318Arj46Rn12L/XZ7sunP3MKv/NB/6sXve
	 JMd51FeDHHMFvBn1IXnAmJs5AAH0/HxPJfJubZrwk3s2pJkAefnm48BJVBegkbVTWz
	 /Sd1wVqb7Ixn6I9J9sfe7OpGKlWecR4Whx3oekVnsigPlkvn9WXZMODKs2Jd4dPJQT
	 2oKHEzKNbcDgLUh0UCvq0dkCcP/v0KrdZfbO3BUmQlbR92a830xrjr4gdqjkXKphD+
	 Md9e9Q1s/LuFJiqox7hLvqb+e7r0LiI4RkJwcvPaLg9+rWO5AXlz0yfXMmGrKjmi/r
	 6H7j5NDmD5oEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7CFC5289A;
	Fri, 11 Dec 2026 14:49:00 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 14:48:52 +0000
Subject: [PATCH 2/2] watchdog: gpio: Support enable GPIOs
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
Message-Id: <20261211-gpio-wdt-enable-gpios-v1-2-6b5ff55f5b0d@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797000539; l=2919;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=Owvu2fZhvXboItV8969NQqMQdMG+uNdWNLmYqSqoGps=;
 b=2ConBxsg+8iYkyIYwN/p8iU1AmTpgYe8E0QDwn3RGQJHzSq5UwYK21UfN0LQNRn58ILHz99Fj
 8D8S+K5WCNcA67T8H5tS2qAG0QDZ+BTlUjzTpQbHYbAlRSltmSVzZJH
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Assert the optional enable-gpios with the first ping, and deassert them
before the watchdog is stopped or when its registration fails. A
watchdog taken over from the bootloader is thus enabled once the core
has pinged it.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Tested on the SG2218 with always-running: it boots normally, and both
stopping the pings and a kernel panic with panic reboot disabled reset
the board within 2 s.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a7031..cde4c3b754ad 100644
--- a/drivers/watchdog/gpio_wdt.c
+++ b/drivers/watchdog/gpio_wdt.c
@@ -30,6 +30,8 @@ enum {
 
 struct gpio_wdt_priv {
 	struct gpio_desc	*gpiod;
+	struct gpio_descs	*enable;
+	bool			enabled;
 	struct gpio_desc	*reset_from_wdt;
 	bool			state;
 	bool			always_running;
@@ -37,8 +39,20 @@ struct gpio_wdt_priv {
 	struct watchdog_device	wdd;
 };
 
+static void gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool enable)
+{
+	if (!priv->enable || priv->enabled == enable)
+		return;
+
+	for (unsigned int i = 0; i < priv->enable->ndescs; i++)
+		gpiod_set_value_cansleep(priv->enable->desc[i], enable);
+	priv->enabled = enable;
+}
+
 static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 {
+	gpio_wdt_set_enable(priv, false);
+
 	/* Eternal ping */
 	gpiod_set_value_cansleep(priv->gpiod, 1);
 
@@ -64,6 +78,10 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
 		gpiod_set_value_cansleep(priv->gpiod, 0);
 		break;
 	}
+
+	/* Enable the watchdog only once it is fed */
+	gpio_wdt_set_enable(priv, true);
+
 	return 0;
 }
 
@@ -157,6 +175,11 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->gpiod))
 		return PTR_ERR(priv->gpiod);
 
+	priv->enable = devm_gpiod_get_array_optional(dev, "enable", GPIOD_OUT_LOW);
+	if (IS_ERR(priv->enable))
+		return dev_err_probe(dev, PTR_ERR(priv->enable),
+				     "failed to get enable-gpios\n");
+
 	priv->reset_from_wdt = devm_gpiod_get_optional(dev, "reset-from-wdt", GPIOD_IN);
 	if (IS_ERR(priv->reset_from_wdt))
 		return dev_err_probe(dev, PTR_ERR(priv->reset_from_wdt),
@@ -210,7 +233,11 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 		gpio_wdt_start(&priv->wdd);
 	}
 
-	return devm_watchdog_register_device(dev, &priv->wdd);
+	ret = devm_watchdog_register_device(dev, &priv->wdd);
+	if (ret)
+		gpio_wdt_set_enable(priv, false);
+
+	return ret;
 }
 
 static const struct of_device_id gpio_wdt_dt_ids[] = {

-- 
2.39.5


