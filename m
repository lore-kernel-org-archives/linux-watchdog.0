Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009491;
	b=RSVcuCSyr1AhU/uMO0Wa7K7RgEz3FgdpB01DYWQAJw1fBZ6ON35iDCkrcvA855fTCMnM
	 Ee/xnyhq3x8JKe7R/CdVxKeaKAWznefuveocEOvOpINeaXoXXQBFBij23jjVoRES/bUCx
	 JxABXwpIcU1/E3Xcq0vCKoxaUP5T111NluW46YuzUVklHwQxnT4Ca9j2giUhNXWAG8KWq
	 AL29+8KwQeAD86yH8f2DbROPm+PdsjYLUnyymRyrrI4aphORj+GD8VCAN53F/hHoVxDT0
	 6byZWAJuWBhGS+M9vYcUMXXI2KrsoM7DJ0meVAVqfeyHlCVwOK0j+3T3FUomZJBW7Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009491;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	b=GUunJtGJZefcTmDRydD7zEf3JDj+k8HEm92BV/ytxMhdvvMVKUzicl8ip14jvcIL+epO
	 ty9rqcCdsU+QNkXk56a8F2bO4UYuw+2lUe3zLeEcOVnqEv/fyxWVaIT3hWhaoJU4IuWDB
	 ixAJQHL2Oev/W7uFFwrEbCPE/GAJErm/TNKWL1kOroz5/cxBv6XKKk8YQ75DB1n0sV2F1
	 z7ZhXYwy1GW51Gzz061U6xhfvLSpls8KfEeBBIEoPUaIMICUhedVNIHGDEoK+8Swnm8pk
	 Bbj6jqdEgQTlPk50DVCfX+WjWxw5IYxbu5HxlBKv39COfbDDmvvlAvQWSf05dI+a/RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA8HW6Gf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50462606A33B;
	Fri, 11 Dec 2026 17:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA8HW6Gf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009491;
	b=EVKMRiBPM2A488dBJvj1AjwYMiU9VX8WZg7EBSl1ks51mQ4q8zszfMTu9K5Bf3PnIynC
	 RhdyXr2ylCbbj1iA+fNWgykf+NRiUKb/4ias3beI+BwJxwLQjREqdELsJs3gi4x6CAaBY
	 lIFhi/5Xsi0sTz7wngMDtmQ11FbpKH/B/QUloy6ZTT66ozctcp2Aj2/G2oGv5YJtlYKZV
	 8QLmtiqF+MbNdYM6F3gPGTiiFuwy6V7fe7CgHSXMnyqiM253Wv8l7ZrnCpPky9QqqgZDf
	 gMm7tPBcrXyS/gaBlvc9FoqtsQItPvT+5KswAEGDHG1jvduB2YqZa+AzzvSe4r7rO6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009491;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	b=QuzAPm3OLQTIAyqG0J/zOpzv07rRDBeAwHzHlOja6S1QHWgcUHMPETRoUU0prPgD3Amq
	 Si3NWLoyS/AdG3NPqQqM8+y/gIxPyKPruQXS37HZohNTk4gHI0sdGtTFOAqMyw8cOGRpq
	 8xnr8mYNNXmirleiD4aX1xZ4x6K3egSWVtv1yMLjrM8Gxwb657JWCvV1KduYa8ueRJH4O
	 tuAU7m/JXHeSYRcUyZ6oTm78n49LXV15SWO/n8e2TFDNHWX6PPVa+oHfWi1w9lRGBg9Qb
	 yX3xqMVt7tj4TFQv7Us4sE13d7+5Sx5vl7wIEMCD2WbxkAhq1954uh2424SLLthaO7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E13B1F01562;
	Fri, 11 Dec 2026 17:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009491;
	bh=ziKBjKWtSYoy8bdTPRkmPWNE5O+RsUMugYF1bTZ0BbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iA8HW6GfF8EyGFIR2+gfskaT56f6lVFrWuCv8aE1VmP8LrjpmUyQ8yGzzsPkAh/ZB
	 +ZN8ibAp+zf99qVfha5bYLT/LS4oiHC/c1q3+nd1fbPSToJ8Fia+d41lTh5jxgn2hr
	 paZ7umWG2N4DLfDMXUmDvNdcxwQ/zl9x1rWQ37l9DHy6jRI5EzEcoMwAY8DWVoQpvW
	 Kh5mDZfWE89qRS4AuKj5vlUflcmww4Vd8+RuXtaQ18+5+unQGcYj2zSMN2S324Dqgc
	 NPW5aUBh13JiCCu5DvnRvL8g5RnZkh3aOcx26IxqydTTZi7CakB63qGuEw640xpACn
	 iINiHBVS3/ZaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A89152942;
	Fri, 11 Dec 2026 17:18:09 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 17:18:07 +0000
Subject: [PATCH v2 2/2] watchdog: gpio: Support enable GPIOs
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
Message-Id: <20261211-gpio-wdt-enable-gpios-v2-2-1062e1611115@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009487; l=2919;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=Owvu2fZhvXboItV8969NQqMQdMG+uNdWNLmYqSqoGps=;
 b=jMzZfDfYxC/HRsfvzC3oeoGIxw4iNbfRV995TQ0/4PL4dM6gGJJnEb8BE7Zf0RpzlpJ2IAO3Y
 9UruBPuku2nCU02X/siPNbcZoMn18/XWu0gvrh3yXESgme2EqkiJs+L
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


