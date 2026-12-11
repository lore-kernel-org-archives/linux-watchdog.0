Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984224;
	b=QhlQcthqm8Ajl1b80LukEDY425nIggxp/LoMqcLskWGfQvo2wrgxgA+sUvtTkzcxgngf
	 RlOx0rQiZs7dyM0U9cjnwcY7Emplci78pclja6ZjL1GFcKmyVgZp6bFOdaBb9zvpBF3I/
	 GnsjqXsB4lQeJneGo1Yhk9C67xXKsrDGpXhH8CFUW8lZWguhi9eVCY/HhkREiftDit3MC
	 U+lSaTKvRVoenGfIKP1vqUifJSlvuVbDD/nYlS5aM/cg1cuGG5cen4ELAh97Rao6xh8Cn
	 PETgalAEWkhojEfAwMn+WK1Av/EWrzxg0UmaILTfBAwOcU2ua3Cqm2P6kznGKuEh3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984224;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TI3jT8rwPDCvxky+vejN7cQOvEoluvUzD5TggT9rur4=;
	b=KYdEAbof16pZMsfgGWK3bCNwFuelKQOe2AlVcZFm4cs7nOSaOyhqGzE2Dzd3uR4AjDw0
	 oQLWLReERHQ4eKkYuUvpzF2YJU758bklxZRNjdkZd0HFlU6TeLPiV3Pn0v6VkX20aK5nE
	 vEAgzZKKDxmQS7+ZHWWCjVCefOuQTHTDTGpvKoGBABGVHvaQafh5jtmsfKHF53WpJdeQN
	 W3yZs7GzdPpZDqwIhqsUOjtNPHM53DuPm6rOFoBS6NxSFn9k/2FvlQGaHHjXMqmP7P7dp
	 LvInAUt2lDAaalIJ4A2yCUCYObuyG3AP4X32jn2At0nyyjaK1UdgqwQWOqDLkN0QIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Vqo04jpr;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A2C606A6AA;
	Fri, 11 Dec 2026 10:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A2C606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Vqo04jpr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984216; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TI3jT8rwPDCvxky+vejN7cQOvEoluvUzD5TggT9rur4=;
	b=Vqo04jpr23qN/X8qO0dbIHNOMOJfzj9erzyY9tPGX0Mdyr5QrPA7hH4Tt+3gmDup/t+DfXYVJqra+dPHxrprtz30NXxrV6GOz7Slq3SnxRSs9vVj4P7rv8ZCLumH16hp24v4RGSUoFODxlNqD65GK8bDot9EXUj6INuuPRZ6HzI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08018447|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00481653-0.000245279-0.994938;FP=17931313636121964027|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kLYAyoI_1796984215;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYAyoI_1796984215 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:55 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: wim@linux-watchdog.org,
	linux@roeck-us.net
Cc: guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] watchdog: alim7101_wdt: honour nowayout in WDIOC_SETOPTIONS
Date: Fri, 11 Dec 2026 18:16:55 +0800
Message-ID: <20261211101655.1859879-1-zhugl3@xiaopeng.com>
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

The driver stops the watchdog from fop_ioctl() when the caller asks for
WDIOS_DISABLECARD, and the close path and the write path both consult the
nowayout module parameter before they let the watchdog be stopped:

    if (!nowayout) {
            ...
            wdt_turnoff();
    }

The WDIOC_SETOPTIONS handler does not, so a watchdog started with nowayout
set can still be stopped from user space and the protection is lost.

Return an error instead of stopping the watchdog when nowayout is set.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/alim7101_wdt.c | 2 ++
 1 file changed, 2 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the ALi M7101 PCI bridge; not exercised at runtime.
diff --git a/drivers/watchdog/alim7101_wdt.c b/drivers/watchdog/alim7101_wdt.c
index e9611c76a269..be1fe5ded7df 100644
--- a/drivers/watchdog/alim7101_wdt.c
+++ b/drivers/watchdog/alim7101_wdt.c
@@ -256,6 +256,8 @@ static long fop_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		if (get_user(new_options, p))
 			return -EFAULT;
 		if (new_options & WDIOS_DISABLECARD) {
+			if (nowayout)
+				return -EINVAL;
 			wdt_turnoff();
 			retval = 0;
 		}
-- 
2.50.1

