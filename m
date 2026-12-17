Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507824;
	b=vSCaXg+t6fOQYnAtEws0QKJXzOBCq4gfqZUeZVftYqFEOzUq5s2KDwE2hg/ACyV3LRPQ
	 L4fjbtGVa3AlYJcCc66RbhBteHMd26dluYrgvQXYrejvvgrR3inPyjvJCLlvR2rYUemgp
	 ZMdCDS7x7cS5Q4f/c1ADziHQowNe/JKpBVYi2n40Bp7R1hmyXePGZkBFENuiobMLeyMZN
	 vPeMW34C2wo3HxULg58liF3CCc7FlzSjde8XOvjVDtGeRKFNdrGGOgmkB8yqbgLVTDeR2
	 9naB9Tj7SuSLA9VCu75VMC2auFQ3ByyzEwtmof1TRmRls5HHyIXT1YW4+YaIxq7Ca6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MwcWC4Lk14f5GulcQjyLigCb0HQzDEU9wP5aiLYwyaI=;
	b=Y2gtiIWo9Esuj3ZmQdaNyGOX9WDLN+jIQt4HQ6QvPHh/ISs17Ih3nNZ5QMLSJYAWV/lD
	 dmCs1hT/xtYgK1EYTAM1Ofqk6sAFBIKSc7okS3YEFREo94xGr2wja6hTpGvmKo0WPnrQN
	 AA3UR+dAlmpocHGTd6MUrmEVCW9Jx8EaEkTrNLsZBG+L3bbP1kT5y14C0zEGfFEfx1C3O
	 O1oeHRZ53eM6cGjsrQhbxSl1TF3G7tVmlZpAKxyXasegrFZBv6UJhBLLJFF0Uta3BWIXO
	 kaLAuRoxGpKz4P36iCCswhs1wrw5EemcIZWH4ht2lGYfiYh6Xxjr70BRF0ShjUqeFLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FR9JiJIK;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B03606A332
	for <linux-watchdog@vger.kernel.org>; Thu, 17 Dec 2026 11:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B03606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FR9JiJIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=MwcWC4Lk14f5GulcQjyLigCb0HQzDEU9wP5aiLYwyaI=; b=FR9JiJ
	IKZ7BiixPbTo3xDj3FdoneR0o0EveR1u5jI/xi/bJS1FS2PjfBgLPF63HgSleJe7
	Rdxp2HMnYv7cRtU1gS2ojV9novvF/+7Y7erLLkGSWUJ8r2HNGhMtVACmHVBtvpVq
	gFiAcw/Nc1NL8bPEckKmNJ1mFPt7mZ4w/PCBslqulM6GRlGvxNtWXiQsebf5ZoHC
	utuk0aMjW7rFdahHb5ixIWYa8NuY79gjlGnkt1TCcdx3doREaPJ+8Joco9thauTA
	Cif1YszlwlhgEe3T5d3oeDHshkk5ZVhvKf0xyN+h6iKH+ZHyVFS5hOVkYaxQoigE
	iElsmltwqfU/0BJg==
Received: (qmail 1984011 invoked from network); 17 Dec 2026 12:43:39 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:43:39 +0100
X-UD-Smtp-Session: l3s3148p1@xm4M59JiYMQujnuN
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs
Date: Thu, 17 Dec 2026 12:43:31 +0100
Message-ID: <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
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

Changes since v1:
* handled get_match_data() returning NULL

 drivers/watchdog/renesas_wwdt.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/renesas_wwdt.c b/drivers/watchdog/renesas_wwdt.c
index 6204300e7785..3e7e5c1e74e8 100644
--- a/drivers/watchdog/renesas_wwdt.c
+++ b/drivers/watchdog/renesas_wwdt.c
@@ -30,11 +30,23 @@
 #define WDTA0ERM	BIT(2)
 #define WDTA0WS(x)	FIELD_GET(GENMASK(1, 0), x)
 
+struct wwdt_of_data {
+	bool has_real_err_irq;
+};
+
 struct wwdt_priv {
 	void __iomem *base;
 	struct watchdog_device wdev;
 };
 
+static const struct wwdt_of_data wwdt_with_err_irq = {
+	.has_real_err_irq = true,
+};
+
+static const struct wwdt_of_data wwdt_wo_err_irq = {
+	.has_real_err_irq = false,
+};
+
 static int wwdt_start(struct watchdog_device *wdev)
 {
 	struct wwdt_priv *priv = container_of(wdev, struct wwdt_priv, wdev);
@@ -74,6 +86,7 @@ static int wwdt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct wwdt_priv *priv;
 	struct watchdog_device *wdev;
+	const struct wwdt_of_data *of_data;
 	struct clk *clk;
 	unsigned long rate;
 	unsigned int interval, window_size;
@@ -97,6 +110,11 @@ static int wwdt_probe(struct platform_device *pdev)
 		return -EINVAL;
 
 	wdev = &priv->wdev;
+	of_data = of_device_get_match_data(dev);
+	if (!of_data) {
+		dev_warn(dev, "Unknown device. Trying minimalistic feature set\n");
+		of_data = &wwdt_wo_err_irq;
+	}
 
 	val = readb(priv->base + WDTA0WDTE);
 	if (val & WDTA0RUN)
@@ -115,7 +133,7 @@ static int wwdt_probe(struct platform_device *pdev)
 	wdev->timeout = DIV_ROUND_UP(wdev->max_hw_heartbeat_ms, 1000);
 	watchdog_set_nowayout(wdev, true);
 
-	if (!(val & WDTA0ERM)) {
+	if (of_data->has_real_err_irq && !(val & WDTA0ERM)) {
 		ret = platform_get_irq_byname(pdev, "error");
 		if (ret < 0)
 			return ret;
@@ -143,8 +161,10 @@ static int wwdt_probe(struct platform_device *pdev)
 }
 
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

