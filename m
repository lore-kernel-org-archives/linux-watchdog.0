Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390592;
	b=KDVC3mF/WYjFOh/PWa9MggKnsiCYLIjk3cLaoVLEhTRBURTZdAqgJDXSjpsP/ofy/ejj
	 06gkPCdy6ZaDwVfPp3jyhGrWCkaCWXrndkZkabJgunc5sHdhhPgjhko4/i7cQBMQLD3Jv
	 wJQ3lIOUF+6HNqKHHbR2wSrVZGvDgOFy5/FIl8fpSJ0Vk0Cx8rCMuq1d7WVGpsU8wnYON
	 C4z8ijFd7AVshe7z8J/4PG39TFijk4eA4Vflrbky0skGIeVqmSGbPQIB4seedTnHVD0/u
	 RZoH+J47ofMuO5ydCZ0RgYRnYhDsVgEE19TEF0tZx7jRL8Eois0+e3wAxe67IyWb5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390592;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WMOEYWEqMek3iTsxP9arRGlIUlq/MnwOmPwEjXOlMMU=;
	b=ZXlBbuoOwgDgi87xc2Ye24a859VItuNDouxqyN+tWeommfnsgna3gYvuJZZJlAr+uZk2
	 yRMuexnKMGuZB2hY0OP6ONngyKcOWply7ANh0nx3rVot3gWBhzO1jODQVW0Z8JW1kEf27
	 caCz/wxw1JPIva1qQzOpSmB8k2RfP4kg+PdEpuC8Cy4O2Ug4J8nErtNlop5gt84hmbE/S
	 MTaGxg9q7VUV4YmOw2xgusu55CucDwQwAAnBiTbGpxX07Knff8YOLHsdSd3lL/v6FvOaz
	 IKBj1rk+LgdvRbbn9wQ7bYKSeYwIf5JoY9qzEyTBZkzIqgVrnONxh57je27w1DIibDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FIj9Hia+;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0D8606A321;
	Wed, 16 Dec 2026 03:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FIj9Hia+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797390581; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WMOEYWEqMek3iTsxP9arRGlIUlq/MnwOmPwEjXOlMMU=;
	b=FIj9Hia+sIux/LAmXxgXKQJzPdXj/2TpqbUqanYUaw9YGZOI1Q+NLFS9BsGvCll2s2cJFD0ggm5S6l7tXC0qoqviv4/8CRxuWVXMgoqdETs9D3ZRjNYjl9tr2Z3IrUl7MmRU0zfJ0ZzO1T7cuF2gLT5DpCsTnM+olOn13ASHyx0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07697665|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00795561-0.00029129-0.991753;FP=8530621797223264051|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kP0aFmW_1797390580;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kP0aFmW_1797390580 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:09:40 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	stable@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH] watchdog: aspeed: fit the pretimeout in the interrupt field
Date: Wed, 16 Dec 2026 11:09:39 +0800
Message-ID: <20261216030939.283441-1-zhugl3@xiaopeng.com>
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

The driver stores the pretimeout of the watchdog in the interrupt field
of the control register as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;
    ...
    wdt->ctrl |= ((actual << s) & m) | WDT_CTRL_WDT_INTR;

The field is narrower than the register: 20 bits on the AST2500 and 22
bits on the AST2600 and the AST2700. The pretimeout comes from user
space, and the core only checks that it stays below the timeout of the
watchdog. The timeout itself may be as large as UINT_MAX / 1000
seconds, because the driver advertises max_hw_heartbeat_ms.

A pretimeout that does not fit the field is truncated by the shift and
the mask. On the AST2500 any value of 2 seconds or more programs a
threshold below 1.05 seconds, while wdd->pretimeout still reports the
value that was asked for, so the interrupt fires much earlier than the
user asked for. The bound added by commit 62d7bde5363b ("watchdog:
aspeed: bound the pretimeout before scaling it") keeps the
multiplication from wrapping, but max_hw_heartbeat_ms is wider than the
field: on the AST2500 the clamped value of 4294 seconds is still
truncated to a threshold of 81 ms.

Reject a pretimeout that the field cannot hold, as the watchdog API
expects, instead of programming a truncated threshold.

Fixes: 9ec0b7e06835 ("watchdog: aspeed: Enable pre-timeout interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/aspeed_wdt.c | 12 ++++++++++--

Replaces v2 of "watchdog: aspeed: bound the pretimeout before
scaling it", which was sent as a follow-up although v1 had been
applied as commit 62d7bde5363b:
https://lore.kernel.org/linux-watchdog/20261214084556.59287-1-zhugl3@xiaopeng.com/

Compiled in an arm64 allmodconfig build (zero warnings).  The thresholds
written for a range of pretimeouts were replayed with the expressions of
the function in a userspace program.  No AST2500 board was available and
the change was not exercised at runtime.

diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
index 09cc4ff2bc2e..e5c5633af5c4 100644
@@ -234,8 +234,16 @@
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
-	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
-		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+	/*
+	 * The pretimeout is stored in the interrupt field of the control
+	 * register as a number of 1MHz ticks, and the field is narrower
+	 * than the register: 20 bits on the AST2500 and 22 bits on the
+	 * AST2600 and AST2700.  The shift and the mask below truncate
+	 * anything wider, and the interrupt then fires much earlier than
+	 * the user asked for.
+	 */
+	if (pretimeout > ((m >> s) / WDT_RATE_1MHZ))
+		return -EINVAL;
 
 	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
