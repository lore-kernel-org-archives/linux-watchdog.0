Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991889;
	b=oxelZ5YDaKUIjev/hE9su3xA3NfC00uUp5XXLMhcOvsMg6e6q/EzrObArVkkNcnjRO7C
	 GyjbUcW7aKHmey7qmbfiRbwXvw7wj3ZxRB/qgA7WrtNDfuekaVT/yvOwNhgKa8SySfO5h
	 hCd2Y0/MZOw8hWdledHgsr10CX0f0OMTOvIJfzEmZ+91tKgYs3V1gLQqyS5p++0cZeRW0
	 NXc7XyvbG4z7nc+Z2Ipj1wV8QlYFEHJNfX9/4vOHaDZjG0tjGVrweAmLjUkyvi4iFkUXF
	 3imdEMTB2pCry+MBuAahHqeDYcu59foF7/SGi62mhKMRDp5KWh+4g+uPCmBvxCyFYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991889;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=niSr6agE/UF5tVgVV27hD/P3ke+WBAehnLU7SUQNty4=;
	b=ptjclOmhlQzGgWy6547gAVw6ivUop2rKSzqDIt07lq6LyE6s7WpCo93Y/HlrbKWTHY2n
	 mLeOjNHbU5M95AY3Txq99/qorfFqSydHr2LHPB6VfQCt3jK7TzAkGPnRqBDIjIA9IR2fe
	 sayaSNo+akHcWBoq+HfATUB85DNZWbQT5F3TB/yv1i99v1V4DdMQjFZ8NuFZHYKRpQapg
	 k4MD9XSK182g1sVdPSgRDwMDj73TBtCgvQ1AaHAIeAnOrsWwsMLp1JaAAQ4fT/Qyj+i2r
	 9ECV6vM4ZY7aKWu/FMKY36+sS5Ap1kWCV9TE3ZdI+ktwlVwSF2NeYTCGzo/+i245b5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GGnSTXNX;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15CA606A31D;
	Fri, 11 Dec 2026 12:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GGnSTXNX
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709bbcd82;
	Fri, 11 Dec 2026 20:24:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Fri, 11 Dec 2026 20:24:39 +0800
Message-ID: <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263037@kernel.org>
References: <sashiko-outbox-263037@kernel.org>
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
X-HM-Tid: 0aa26510155203a1kunm8cd104dfdbca7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkwfVhlMHRhNSU1CGE9KHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=GGnSTXNXJLhMTP9eROV4SvDmyHrAmutyspx1E7u29oYv5ASHjYjqsHObHcJ3ewErBkrEF0M+tKGtIUBlxwnTtOF/NL6JJfpbwFQsDTwFiJldjl7KkB888nkvsXBHz/kS/MTeFz5zwFhwSvbG2xEUKUCq9XV6uaIwvyahOpxobvc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=niSr6agE/UF5tVgVV27hD/P3ke+WBAehnLU7SUQNty4=;
	h=date:mime-version:subject:message-id:from;

imx2_wdt_probe() requests the pretimeout interrupt before
clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
interrupt left pending by the bootloader is delivered as soon as
devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
while the peripheral clock is still gated.  Registering the IRQ before
the devres clock action also makes teardown disable the clock before
freeing the IRQ on probe failure or unbind, leaving the handler able
to run with the clock off.

Move the IRQ request after clk_prepare_enable(), the devres clock
action and watchdog_set_drvdata().

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/watchdog/imx2_wdt.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

V1 -> V2: Move the IRQ request after clk_prepare_enable(), the devres
    clock action and watchdog_set_drvdata() instead of only moving the
    drvdata assignment, so the handler can neither run with the clock
    gated nor outlive the devres clock action.  Suggested by the sashiko
    review of v1.

Link: https://lore.kernel.org/r/20261211091851.556369-1-yuanfuxie@stu.pku.edu.cn

The v2 module was rebuilt out of tree against the v7.3 forensic
source; default and W=1 builds report no compiler warnings (the three
modpost warnings are watchdog-core symbols that the test shim provides
at runtime).  With the same fake imx2-wdt platform device, the same
3 s window after request_threaded_irq() and a pretimeout injection
every 20 ms, the handler ran more than ten times inside and after the
window without any KASAN report or Oops, and the guest powered off
cleanly.  Reproducer available on request.

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 4240732b2c34..f3655f2a391c 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -305,12 +305,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 
 	wdev->data = of_device_get_match_data(dev);
 
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	ret = clk_prepare_enable(wdev->clk);
 	if (ret)
 		return ret;
@@ -342,6 +336,13 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
 	watchdog_set_drvdata(wdog, wdev);
+
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);
-- 
2.43.0

