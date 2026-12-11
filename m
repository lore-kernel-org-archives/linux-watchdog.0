Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984221;
	b=YESCQEDJ5Q2/b4IgEVjhz/q/Tp6frivcTXSSEkpyxZo/It8+aTLPAuFqrooZYaZnqADg
	 a/3Vbx1Muc8hQPF/7u9PZdISlieDmSsyJZNkfPjrxnA7BHvWTfavXoXX7RTL8ri8KuKiE
	 eoF4UjCdaVRhDVyX6mZsWKnTQgW6500ROme42mu7TWCJY0G/FLwFUSf7/rYU47peuAGhK
	 4ry6oNTFmNYRLT8YvlLtSSu5BlNN3w828htxXcNjed3tk4VntH59ljH8IBntei7z1X/eX
	 85Srk567cS87qJxD9pieXHWtx6BersN5egbafsnX0qtsDFFCn6xhYZgRDPxS8wq0m7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984221;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=onrenVISoOBGzg9/mzs9Jz32L54dNqevECZt2Q4YN54=;
	b=G+5++FEkijwILVSeRvVyZ92a7jaDvtPoU807b2Fq7by+fxv/t6P7PZnL5RXJcvVOpe9S
	 Gskt0SSfX0ZXdvKou2/cA6Xbs7cR1JuHjX5yaqsPhiX5+Iz+9p/3nFGV64mkFj/+wsW8P
	 8roiVaI5fg83A/4yXWjz7HGC5q4HVEBBTsCCmt9ChxR8uPGR0Zm6Up4Wo5dRVFH5PaCvA
	 t4Y3sSsvovnp6I5nmmCUJ9Jttsp4gbP7BFikSd4Bn3F3Fq7OZzB02LQt6BxFr5663BYlk
	 svLxachDxDOxmMsO2/5L62vE4HRHzu4OPzXMcK6hS2f4dDgH2tBOpV+zliBkqlx8f+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=um6ZC4Lc;
	arc=none smtp.remote-ip=115.124.28.220
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com [115.124.28.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAA1606A33B;
	Fri, 11 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAA1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=um6ZC4Lc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984217; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=onrenVISoOBGzg9/mzs9Jz32L54dNqevECZt2Q4YN54=;
	b=um6ZC4Lct9T49Hekjut/54BvsYsNRee4M4Q+Xa5Fo6trFQFz2TQB3MbFsMTna+CCmajt+u7jxY5S2NyYpYkSw/03e3RGI3NkXhUEVBS9f0Sr/rmZi0URqI2+sCZR8BJb/63EOmU4BllTWUsu14tsD1uNsBetMEcEKBZISzyl2PU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07674485|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00713186-0.00165986-0.991208;FP=16313112086963244979|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kLhCDyN_1796984216;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLhCDyN_1796984216 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:56 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: wim@linux-watchdog.org,
	linux@roeck-us.net
Cc: guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org,
	joel@jms.id.au,
	andrew@codeconstruct.com.au,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] watchdog: aspeed: bound the pretimeout before scaling it
Date: Fri, 11 Dec 2026 18:16:56 +0800
Message-ID: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

The driver stores the pretimeout of the watchdog in a 32 bit register
field as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;

The pretimeout comes from user space, and the core only checks that it
stays below the timeout of the watchdog. The timeout itself may be as
large as UINT_MAX / 1000 seconds, because the driver advertises
max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
bit type, and the truncated value is programmed into the hardware.

Bound the pretimeout by the maximum that can be scaled without
overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/aspeed_wdt.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the ASPEED SoC watchdog; not exercised at runtime.
diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
index d4bd41cb801e..bb00d3f438df 100644
--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -229,10 +229,14 @@ static int aspeed_wdt_set_pretimeout(struct watchdog_device *wdd,
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
+		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)
-- 
2.50.1

