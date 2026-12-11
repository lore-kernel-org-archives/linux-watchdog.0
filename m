Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984228;
	b=I38780apJXGLG8SS9tbtNd/8WAbBUjmb+akgjHx2oEjgB+DaF6sc8RfwS7QODVE3emU7
	 iWywGQ9y1vMepg+XUVuv/moBbHdmy22VpqQFmm2kTen+ZNTKveQhYT0PnSnzd/qSY9r0k
	 AF4+o9HqsScWotXvqvilNniJmN0K9KvtJUAGJvjIZSXrLZHvY/i3qtwCLmBdnstfryrWx
	 24FqbeOL+CMd0PfeneLh/s0l7RnwHQSHhremlL5dJwkVsIL9pe3ubCtPvlwqpwjWkZneY
	 MJ2UwGAACYXeYGwzjuEG24iUhDsgYlFnW7eMvBBvMdDxDnaISC8n+HK+K/fgiGuUepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984228;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+nw3moFVoQojCcMrXu/NnlWbTr+w/LvfdNOMzIRHTA8=;
	b=1UwO/7VCl2XR0R0RNCTFNksOZK25mB1U2pftrrIlPF/glByCTFu8UyvYgeHjZGaNHO3v
	 WVzlZZMiKWtRTplhO806m+lqMpb5SE93BBI6pbipLJqZ8hi5h/ex2Jra8uxRQOnfH4LsJ
	 IS3Jlg/9Z/a+ocen4qIqU+nYAyJjl0Ddec2PtZT6UQe6DR+qYnoRUFYoZpC5VMlfuPNDd
	 OePZlzUh+5cp/UP1JrGLbB/W15WWoIjmizRghMhsgDefvlaC2yxfnQ+/eEkfL8rs80VLs
	 hGWDjKyzi+2WjQWiwgEPcVDZDxRcPyNcCOMawGKoCtXPOIO6RhOvIB6ck5TTV0dYVlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=atZiYoLy;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248DD606A6A2;
	Fri, 11 Dec 2026 10:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248DD606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=atZiYoLy
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984218; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+nw3moFVoQojCcMrXu/NnlWbTr+w/LvfdNOMzIRHTA8=;
	b=atZiYoLy08+Lr04X27IGzY+3IzS3EJTn1CUDVR8v+98YYniU1AO9DA59OYAOf/UFtAtZYFSqKBjq1Nf+RCGYtwgkQID1f6SI1LUyrOJ0W1K6Czi4br4eTeIVIhR0JUklsy4l4quSzCSAhKO+XUlCT0oN5dxV9dL6xKD1HQ6+xWs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0765167|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00870574-0.00189178-0.989402;FP=11692426619550060499|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kLXO2xP_1796984217;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLXO2xP_1796984217 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:58 +0800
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
Subject: [PATCH] watchdog: aspeed: bound the timeout before programming the reload value
Date: Fri, 11 Dec 2026 18:16:57 +0800
Message-ID: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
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

aspeed_wdt_start() programs the reload value of the watchdog from the
timeout in seconds:

    aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);

The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of up
to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
register holds 32 bits at 1MHz, which is exactly what
aspeed_wdt_set_timeout() accounts for:

    actual = min(timeout, wdd->max_hw_heartbeat_ms / 1000);

aspeed_wdt_start() does not, and a large timeout makes the multiplication
overflow so an unrelated reload value is written when the watchdog is
started.

Clamp the timeout the same way as aspeed_wdt_set_timeout() does.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/aspeed_wdt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the ASPEED SoC watchdog; not exercised at runtime.
diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
index d4bd41cb801e..175e1e81c2a7 100644
--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -184,8 +184,9 @@ static void aspeed_wdt_enable(struct aspeed_wdt *wdt, int count)
 static int aspeed_wdt_start(struct watchdog_device *wdd)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
+	u32 timeout = min(wdd->timeout, wdd->max_hw_heartbeat_ms / 1000);
 
-	aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
+	aspeed_wdt_enable(wdt, timeout * WDT_RATE_1MHZ);
 
 	return 0;
 }
-- 
2.50.1

