Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=fUfYV14LQ+C+mhRXY7B+0wgBqrmxItE9RHiGrat81W3Zzksto6JaZZ2EmrOYl7R3hNHL
	 qDJHdaAKOjXQOIKlhLk+EwFvRSG41860kGh6uswHaaV+nPjKUm7i9B89TaCcIgChaFQz+
	 KNDeTIGeLVtJ07W4MPK12xceFT+1nvFZgFk6mptxXY/xsUDPk5lku1d+5Aiv2y2v+I5Zv
	 9WEiVyXSG4HAsoviXD06PVBYZIQBpfuZM4uALqAWUztjkDy7IauE9Qh4O57H6x/FUrd6S
	 uIuPoevexWFRdFUThiNBt6BCOVPyfeP6hDnus+AZdkq4t+P4ReEn0T+eo4t0OtHfpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YbzXWVyUMBgEq1tT/JSt4046NvlY9m8Xi+ehDMeHYUA=;
	b=HBYEujqb8RFfX2XQChb0BX0sL8PzoZq5yI3rps4vRQ1Mtdc5dG5CZDAEWnA6tAXlLwzm
	 u1InFBfht4KG5qIVdIlpD9ydWWjHoBdNCl2HkvJa+n5Mx4YssToWJJugafto0o6ntGkFh
	 TYNCnpFYR92TMDd58ykDxUZNvKHJ7IqzpRh9YN+sviCPSZwZZoAHtUXWNr76l48Fs/Mus
	 y67jn0QR0/6jtLuIpLgpQilBSywhuDyUEhJBLJXoMTHOoAipX0PKlstrUYnj7F4RCYEvP
	 0ZB9B9asWoLg5CLFNEGSa+DS7bhTuKV6VMbr1UpfHD5ZivEMaSKvInjO1fMS8k3XL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OXxxfYth;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F52606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 16:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OXxxfYth
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=YbzXWVyUMBgEq1tT/JSt4046NvlY9m8Xi+ehDMeHYUA=; b=OXxxfY
	thZzADPwVqj8o6kmp/g6EB00wZtvBrji3iPyJl60SrLo4zty0ssvVumOpwdhrOcP
	ebakBB80g3TJAodV34ufdlSHzumc07xU51gLRikW4o+NkdpsqQczxL/TOK5tPhma
	QMq4hOilF+U+yrMp4wkSuOOd78M7ipdaAqhToIEPXGY69mYnP/nreFzDIF3OjEDy
	McpGGZmhg8ZWVFR5bjCnWoTIRpaf0/BuY5PfLh32kCkCUtqe9tQsqgMlyfN4tdcw
	WLaxLHA3t37Z+Xbm8RPWoHuPwPjZDbJSckkf1SQgleJbhwcYV38oBfPqF6oGA6tQ
	+efIlL4P0HulQZag==
Received: (qmail 1113879 invoked from network); 16 Dec 2026 17:38:32 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 17:38:32 +0100
X-UD-Smtp-Session: l3s3148p1@CsfC58JiOKgujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs
Date: Wed, 16 Dec 2026 17:38:22 +0100
Message-ID: <20261216163820.25441-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
References: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

These SoC utilize only one interrupt. Adapt the driver for that.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Change since v1:
* use match_data to distinguish not of_irq_count()

 drivers/watchdog/renesas_wwdt.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/renesas_wwdt.c b/drivers/watchdog/renesas_wwdt.c
index 6204300e7785..45431683430a 100644
--- a/drivers/watchdog/renesas_wwdt.c
+++ b/drivers/watchdog/renesas_wwdt.c
@@ -30,6 +30,10 @@
 #define WDTA0ERM	BIT(2)
 #define WDTA0WS(x)	FIELD_GET(GENMASK(1, 0), x)
 
+struct wwdt_of_data {
+	bool has_real_err_irq;
+};
+
 struct wwdt_priv {
 	void __iomem *base;
 	struct watchdog_device wdev;
@@ -74,6 +78,7 @@ static int wwdt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct wwdt_priv *priv;
 	struct watchdog_device *wdev;
+	const struct wwdt_of_data *of_data;
 	struct clk *clk;
 	unsigned long rate;
 	unsigned int interval, window_size;
@@ -97,6 +102,7 @@ static int wwdt_probe(struct platform_device *pdev)
 		return -EINVAL;
 
 	wdev = &priv->wdev;
+	of_data = of_device_get_match_data(dev);
 
 	val = readb(priv->base + WDTA0WDTE);
 	if (val & WDTA0RUN)
@@ -115,7 +121,7 @@ static int wwdt_probe(struct platform_device *pdev)
 	wdev->timeout = DIV_ROUND_UP(wdev->max_hw_heartbeat_ms, 1000);
 	watchdog_set_nowayout(wdev, true);
 
-	if (!(val & WDTA0ERM)) {
+	if (of_data->has_real_err_irq && !(val & WDTA0ERM)) {
 		ret = platform_get_irq_byname(pdev, "error");
 		if (ret < 0)
 			return ret;
@@ -142,9 +148,19 @@ static int wwdt_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct wwdt_of_data wwdt_with_err_irq = {
+	.has_real_err_irq = true,
+};
+
+static const struct wwdt_of_data wwdt_wo_err_irq = {
+	.has_real_err_irq = false,
+};
+
 static const struct of_device_id renesas_wwdt_ids[] = {
-	{ .compatible = "renesas,rcar-gen3-wwdt", },
-	{ .compatible = "renesas,rcar-gen4-wwdt", },
+	{ .compatible = "renesas,rcar-gen3-wwdt", .data = &wwdt_with_err_irq },
+	{ .compatible = "renesas,rcar-gen4-wwdt", .data = &wwdt_with_err_irq },
+	/* error_irq is routed to the ECM module instead */
+	{ .compatible = "renesas,rcar-gen5-wwdt", .data = &wwdt_wo_err_irq },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, renesas_wwdt_ids);
-- 
2.53.0

