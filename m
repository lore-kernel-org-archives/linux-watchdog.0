Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420683;
	b=GgaUClhtX0xladq28PBWgL5JMTcgL/OUsL3ItLDECYCXTJnvOvUbw3oOgsH/QMXBVQCA
	 3v0N5Jy4qxqd/TluKd6wZ8Z12N1XkuN7PJvRK0Ras0MQKMtgRbm6YGVuEdbvqVKI+QIlu
	 cBkYIY+RN2GIyzh4v0y+i0b9I+Z8hOXhnRCzWIzsj03RVWCA1bSQ2cC2A3KW638Ilveuu
	 RKPrMHwkYL4IjJVPVwIPOcxBnU/BN8K//V6zWHs3xI1IZAgKvgJzhdaCMscQP+cIM3GpO
	 ztHWkU4jkfrD96fsdSWZloBH4TJQJ2mcvyz/DOkre79LpZdfoBdbgWTN7IL1ycdRgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IdNVMz/kidrObekGQTHQIYmZjnnWq0RE9lhAIs6q6Zs=;
	b=YYdAQanIRiKf6wXvqyr4t+Di5HX0KbpS6VCCqWh1nr8DMQHb7PWlxI4Ce3Pgs3j2Rj8o
	 +tFs0rQdghngSeoqYmqNGyEVa12V+IFPAXBAkbDXaHqzruSdzSjKjpFbH5MPZhClD6zw/
	 3vJL54T2b1ZbauATu1iwviiFLWXXngAkvy9zuD1Kb1XDNQC8jvKNA/8sJset27pGHNGd+
	 7CvC/Mbyv7w3z1fv7Dd4RBtznEXp9xKHmxMm1gnw6Vb8FE2VVYownRjKUe0t4cIDvAhHk
	 VD0rEFxwJCXyhq5XvRjRAdfX7DLJoPpPcp9MtMj+eALSzKQbqG5neh1w2fclaNfYmHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=DQUpN4Xj;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682BB606A329
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 11:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=DQUpN4Xj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=IdNVMz/kidrObekGQTHQIYmZjnnWq0RE9lhAIs6q6Zs=; b=DQUpN4
	Xj37dwG+RCDZUSXZQYHtJnujYI7lRloGt5Y7fHf0IUNO3vNWALUItV/8qCNNc2yR
	QsSjRD23QL3XMEivmizsgO7QD1e6rKmtiiOU6a1W7QrXZxP1BBbyQCdhBgPPQ0ES
	aldudiMKriUsmr/5nn7V8mynR0T7EMEJlq4FqHWIs0Dh4vg7ieXUWvFZJK/2gW9T
	oWPUa3hoEr2Dk8LJ8ghYlKhbEd0zqkvA/VWiMriSOisTPRVCCpF9rcaC3ExtoAZX
	4kUf8hpTtvymfP64lhiszeDZAsuuf9vCt3MvQ6N7NyPTXrzvnTqtRc6tfzYDZ7GA
	c5IjYNJ0+XRnD4nQ==
Received: (qmail 1025028 invoked from network); 16 Dec 2026 12:31:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:31:19 +0100
X-UD-Smtp-Session: l3s3148p1@LkEYnb5i2Jsujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs
Date: Wed, 16 Dec 2026 12:31:12 +0100
Message-ID: <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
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
 drivers/watchdog/renesas_wwdt.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/watchdog/renesas_wwdt.c b/drivers/watchdog/renesas_wwdt.c
index 6204300e7785..648c91e5cdf9 100644
--- a/drivers/watchdog/renesas_wwdt.c
+++ b/drivers/watchdog/renesas_wwdt.c
@@ -17,6 +17,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/watchdog.h>
 
@@ -77,7 +78,7 @@ static int wwdt_probe(struct platform_device *pdev)
 	struct clk *clk;
 	unsigned long rate;
 	unsigned int interval, window_size;
-	int ret;
+	int num_irqs, ret;
 	u8 val;
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -115,24 +116,26 @@ static int wwdt_probe(struct platform_device *pdev)
 	wdev->timeout = DIV_ROUND_UP(wdev->max_hw_heartbeat_ms, 1000);
 	watchdog_set_nowayout(wdev, true);
 
-	if (!(val & WDTA0ERM)) {
-		ret = platform_get_irq_byname(pdev, "error");
+	if (val & WDTA0WIE) {
+		ret = platform_get_irq_byname(pdev, "pretimeout");
 		if (ret < 0)
 			return ret;
 
-		ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_error_irq,
-						IRQF_ONESHOT, NULL, dev);
+		ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_pretimeout_irq,
+						IRQF_ONESHOT, NULL, wdev);
 		if (ret < 0)
 			return ret;
 	}
 
-	if (val & WDTA0WIE) {
-		ret = platform_get_irq_byname(pdev, "pretimeout");
+	num_irqs = of_irq_count(dev->of_node);
+
+	if (num_irqs > 1 && !(val & WDTA0ERM)) {
+		ret = platform_get_irq_byname(pdev, "error");
 		if (ret < 0)
 			return ret;
 
-		ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_pretimeout_irq,
-						IRQF_ONESHOT, NULL, wdev);
+		ret = devm_request_threaded_irq(dev, ret, NULL, wwdt_error_irq,
+						IRQF_ONESHOT, NULL, dev);
 		if (ret < 0)
 			return ret;
 	}
@@ -145,6 +148,7 @@ static int wwdt_probe(struct platform_device *pdev)
 static const struct of_device_id renesas_wwdt_ids[] = {
 	{ .compatible = "renesas,rcar-gen3-wwdt", },
 	{ .compatible = "renesas,rcar-gen4-wwdt", },
+	{ .compatible = "renesas,rcar-gen5-wwdt", },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, renesas_wwdt_ids);
-- 
2.53.0

