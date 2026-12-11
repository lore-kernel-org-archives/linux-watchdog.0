Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984231;
	b=TBCTn4dfYrGyHqfFggh+k//3HuAm4k09xBde/3uS8LlC2gVjEboI8lEopZKlQa+i0Bla
	 DbQf2MlrLX2EG/Y0VPkOmX5K8VFjlJJ7/svZ+BeCyyHiVE+/WGnLe/Y6jjJgaKrJ8VJEb
	 a2YpnM8xUMA6AN+D3KCY1ErvERLc+ab6koSe8Pj3KrN0ZpNzdByFOa2QtYQwC7pwOSzAt
	 bl8fIVj5LWUKRizyrq94O5iwdBP2LEkGQUwhtZDwNSrNrT7rnv82pQgTPCs9sKqQhWAlj
	 kg086T7HY5BA7SawFGRy7OUlsefO129xzTtFiDljeR0Suf4UNxZXIJaJTU8TMn4xdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984231;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q+8csmzeMpHBJkTvz8SV+xUW3D4yWodDtRuZNWoQHHk=;
	b=plUs/wvqpRxvMnRWTw6FAuOLVJmQcY7WtphNMKlTr5Gu63WbETk4QAWtbWJCBrNSDlKr
	 fpiexaTzp2diE2lDlLgf5pJ9mRh9raH+2h56GnD5qzVCMByP8ABQlolgPuzoiNcz1geIa
	 PMJzP8p5IrL98q3ALFK1TXZwm2mM7qEo4DdEOy9c4Zv0rm0E+YNtHZKtbIvgVhMr77jjN
	 IXAWrt/ezA2YBL8+mwh4sWuOgu/tnQOJMa+oPY227O0VcqJCNHLCmO3DK3aZPdWQQ1CI4
	 trQ28e2H3kH3ws0ls/Cy5X6m42JyQPNwLIT/LDcJWZt5NsnrYlRw7wnUnc4xT9bDUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lPSZzuZQ;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B70606A6B6;
	Fri, 11 Dec 2026 10:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B70606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lPSZzuZQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984222; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=q+8csmzeMpHBJkTvz8SV+xUW3D4yWodDtRuZNWoQHHk=;
	b=lPSZzuZQXXyGS+ZCgwfrqToR67k3qoMImQsUiqpQsT9A0ID6mpyvPxX18IoyRaQJJiqqe8qQ/Ors2+gnIl82i6Y8fvdwDLb/ZdKiH6oQmrVJsahjs+aK63FhN8Rl+kPpbL4bbEnZKDMkEv/rlXLnC04dP7M5PdGOYRfQFUxjvZY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08328839|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.010616-0.00267899-0.986705;FP=18180275396777503893|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kLYnitj_1796984221;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYnitj_1796984221 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:17:01 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: wim@linux-watchdog.org,
	linux@roeck-us.net
Cc: guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] watchdog: wdt: bound the heartbeat to the width of the counter
Date: Fri, 11 Dec 2026 18:17:00 +0800
Message-ID: <20261211101700.1859987-1-zhugl3@xiaopeng.com>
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

The heartbeat selected by user space is scaled by 100 before it is written
to the 16 bit counter of the WDT501:

    heartbeat = t;
    wd_heartbeat = t * 100;

    outb_p(val&0xFF, WDT_COUNT0+ctr);
    outb_p(val>>8, WDT_COUNT0+ctr);

The accepted range is taken from the unscaled value, so a heartbeat above
655 seconds makes the product exceed the counter width and the watchdog is
reloaded with a truncated, much shorter timeout.

Only accept a heartbeat that fits the counter once it is scaled.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/wdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the ISA WDT501 watchdog card; not exercised at runtime.
diff --git a/drivers/watchdog/wdt.c b/drivers/watchdog/wdt.c
index 71517a9f8a7b..14cc17a2b239 100644
--- a/drivers/watchdog/wdt.c
+++ b/drivers/watchdog/wdt.c
@@ -182,7 +182,7 @@ static void wdt_ping(void)
 
 static int wdt_set_heartbeat(int t)
 {
-	if (t < 1 || t > 65535)
+	if (t < 1 || t > 655)
 		return -EINVAL;
 
 	heartbeat = t;
-- 
2.50.1

