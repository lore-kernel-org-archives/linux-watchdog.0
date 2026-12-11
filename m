Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984230;
	b=zFMEdTqAX2E77xHlQPiiHcHvFXL/7usIq8iiYKBP+k36yeMG6CPvJkdrgUVEciTF2vOE
	 T56crSBzQiL3VIpWVif719XfxXd8cZyNs8N7CTrMmcGGlJdEhaIv10VuwA1IPUJGH63eP
	 KibHP9+sntt1YvvmM79Q1ixDd1d15iLJEB/xCjY/nWRNiPbGBj7SZji8h4z6E3CIIA1SV
	 V91OPQbclXgOpdHs82bF/mV24LcZOjAu0KdSuiNFVjOjBAIiBIsLDqsgAYVn6lUSaIoyv
	 uAXrpvrjHGUcq7EJ2ugm9oM/XBNxzQSbWoURCmJg+QjQ7PfA6NH35jWBDHIbVdiBWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984230;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HK9Rk0yMV7PbiXMVRyAi9SgkOp4dgSEgsmfAQUCcxCo=;
	b=oZGVecVDvwCCgcvYWgTvmgUdkBKxTzrIX9aGpYAxkGipc6uEKWw+hy7Ug/Vsjh+pFxxw
	 H3Qo409ZW79BbuBG5p+4Y+z/rgMnsbShz8lhGI+5MWyTzKEIy50U7/hd9PojKMybElp+K
	 KDxxKP8DHTSmReNKCHxCHvbDuoSvwwu84in/Jm3YM38k3kZDrsSpveXCUodslDR9vzgau
	 +RenJ0/hainRcQK41FaA6zdbhhorhVXX+j7tbKGr1VXYHKHuF8s3VTRt73QHYle/BhX/P
	 +l+LQIMgbD099zXFGvTI368BIirvTuFmjTaJofRONg04CPJvcIGuVp3GGLN9GGwDjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kT5nVTaH;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041E8606A33A;
	Fri, 11 Dec 2026 10:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041E8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kT5nVTaH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984221; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HK9Rk0yMV7PbiXMVRyAi9SgkOp4dgSEgsmfAQUCcxCo=;
	b=kT5nVTaHdxEbM9cYMngjOpSg+ocGoFb899+1q+V+QKFlhTMhClczV/e7SC3s4BHcUaF+QJR+TD9oYzExUXot40TEELdOq/yZILe2xoxe6GRJDxIL8hVCWaqwqQy5Fdbv5vqHZNvZAQrfpiiX1lu79Qcnjqc5bEVwKjz1QkxWNWo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1602897|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00216107-0.000267309-0.997572;FP=12162173926058478788|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kLWT6Kg_1796984219;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLWT6Kg_1796984219 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:17:00 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: wim@linux-watchdog.org,
	linux@roeck-us.net
Cc: guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org,
	jim.cromie@gmail.com,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] watchdog: scx200: bound the margin to what the counter can hold
Date: Fri, 11 Dec 2026 18:16:59 +0800
Message-ID: <20261211101659.1859966-1-zhugl3@xiaopeng.com>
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

The margin selected from user space is stored in a 16 bit restart value:

    wdto_restart = margin * W_SCALE;

Only the lower bound of the margin is validated, so a larger value is
truncated when the product is assigned to wdto_restart and the watchdog is
reloaded too early, resetting the machine before the timeout the user asked
for.

Reject a margin that cannot be represented in the counter.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/scx200_wdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the AMD Geode SCx200 platform; not exercised at runtime.
diff --git a/drivers/watchdog/scx200_wdt.c b/drivers/watchdog/scx200_wdt.c
index 4dd8549e3674..7b7e17dc39f4 100644
--- a/drivers/watchdog/scx200_wdt.c
+++ b/drivers/watchdog/scx200_wdt.c
@@ -181,7 +181,7 @@ static long scx200_wdt_ioctl(struct file *file, unsigned int cmd,
 	case WDIOC_SETTIMEOUT:
 		if (get_user(new_margin, p))
 			return -EFAULT;
-		if (new_margin < 1)
+		if (new_margin < 1 || new_margin > 0xffff / W_SCALE)
 			return -EINVAL;
 		margin = new_margin;
 		scx200_wdt_update_margin();
-- 
2.50.1

