Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984222;
	b=RlTikxFJEb6soqODs4wdrHTW7E8qD4oyrM3it9QYZ0d8UPhl50r9UyczO3Yy3lwHmTd3
	 0t8s5waa99EYCaZKFVMT4Sphj4ljtzGNl7XWEDl7xY7kWPt6tJd9kMI82InkKRGmvgAoX
	 Ou6IuYtWqIX5Z907mEl5CJiGP5fE+IXcelOardEIkgWqnvPR1fWg9Gl2myT96s/JAf+iH
	 i4hxLWj3gbQxU9uU21Ame/ryEeYSu2GLdf1B7FiPtLRLTQRZA3qt+JuLo+BHdc7cDw70i
	 rpjN/Bvea47F3hJIz6sf8air+qXODOV5CYTF0qlxvpqhiHk2Wyvi6CfsZk1WPbAsoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984222;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CNCA/roR2OH6NdVLfeI9gR2EMxPJR+WDJ2ZffNIS1ck=;
	b=st10CRF2zsF5LtCWuBAjheoSCCL8cWH55Z9PSxQN0gnFB3unFd0jvIwhUaLij++c/9Ps
	 YO7k9uOquUXiHjDvKU4Fx+LzXvw+msSWgUcPPKayxsYrwDhBs2agNFsdSknSNPszaUIaG
	 2B0WBmEpImIuPosfcJ52aU1cVVua/2NNXWT2yFuF1rac/7SxsyHAQznddirPrxA0O0Xzs
	 0UjciZzvV2tXkajQIFMicWsaItgjGp0roPM/4ATFKWza/+uP4NO7ossQaLoSgU3499jUO
	 8CMVzVAH6iiSTxpS6/KFp+7P3xPSsWS6SRxvAk/G7cp++rK95n0QTcooII09KWXjndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rTM2oxcK;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA801606A685;
	Fri, 11 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA801606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rTM2oxcK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984219; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CNCA/roR2OH6NdVLfeI9gR2EMxPJR+WDJ2ZffNIS1ck=;
	b=rTM2oxcKHGSyaxKcGr5rr2DSkyid9AM/0G1zHnbakge+K13pAqfXAobS2bxx1t9ak7ILIeRyR2I7fkYHw29kuW71PIKQ48dgCGDW704PVcrUDihnloTACYGkFfhEYL1eqxqHdpafPvzTbI88WSUmizPMdSC/6poUMq5V9vve+G8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08699029|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0764123-0.00268953-0.920898;FP=4502570758689472387|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kLaM18Y_1796984218;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLaM18Y_1796984218 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:59 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: wim@linux-watchdog.org,
	linux@roeck-us.net
Cc: guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] watchdog: pika: validate the heartbeat from WDIOC_SETTIMEOUT
Date: Fri, 11 Dec 2026 18:16:58 +0800
Message-ID: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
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

The user space timeout is taken from the caller without any check:

    if (get_user(new_value, p))
            return -EFAULT;

    heartbeat = new_value;

It is then turned into the next deadline of the internal timer:

    pikawdt_private.next_heartbeat = jiffies + heartbeat * HZ;

A zero or negative value puts the deadline in the past, which makes the
timer stop patting the watchdog and reset the machine right away, and a
large value overflows the multiplication.

The hardware is programmed for WDT_HW_TIMEOUT seconds and the timer runs
every WDT_TIMEOUT, so only a heartbeat within that range can be honoured.
Reject anything outside it.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/pika_wdt.c | 3 +++
 1 file changed, 3 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the PIKA FPGA watchdog; not exercised at runtime.
diff --git a/drivers/watchdog/pika_wdt.c b/drivers/watchdog/pika_wdt.c
index 09fc76aaa051..6cbfca0b38c8 100644
--- a/drivers/watchdog/pika_wdt.c
+++ b/drivers/watchdog/pika_wdt.c
@@ -196,6 +196,9 @@ static long pikawdt_ioctl(struct file *file,
 		if (get_user(new_value, p))
 			return -EFAULT;
 
+		if (new_value < 1 || new_value > WDT_HW_TIMEOUT)
+			return -EINVAL;
+
 		heartbeat = new_value;
 		pikawdt_keepalive();
 
-- 
2.50.1

