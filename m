Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773158;
	b=eekSM/e0udTHM93MGpKc/UL36nRtTWVyxDtvBFi8ybsqqANO3PF5sFtOeFJlb3BaQWhG
	 4C2nD6EZ8dUofe2I1KwYX0Es6Cdnd9G2+HETafkInq1s1VML8RPZ7tliZoMjHxNydT2Gm
	 udt0H5FvoG4YufqDeFJKrCobnLUcJd8BIZWgdXsXaN1IvudtiipYH6+7hxaOCEjWCb07b
	 ZOHvcm2tQ6PHE0xxVCNKDtcEWZgmZpTecWuod/YjqZj+Zu4enPR7F9Anis6JH3hkzl/Wl
	 EbWxw00BgESHLYtovgOyOmBt2edTQ8chPIM0oWc4DoXWlcFoldjYIfIdB1phdtNseDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=23NgKFABc+WK4VSie064CnXr7Di0pN/M9Swn4iiB148=;
	b=O0h5+ItQEHLcLJc8DHB8Krz6rgnhPbDggT6Ft8/fGpXxGwT4lSuoP+AVE8pPZ5+m8x8N
	 oDHY7rw0MxrR6TzCZ8tAelqnGOJuMlBwBX1+4CC4a0WI82WAgy37F0D7jVVYupzuaoKHd
	 cg8u0NVZCpKGBx9LN/NSm04ZDjhdddz3E+kCFXwp7f25zmPs+YqhhIJE9laTdReyERT5F
	 YYi7o9HV93vC/OaSiibZyQJjlN3fYKzlpEky7foBYKBFTMImKhOTLeCje9UhuBQKusS/0
	 aZ8ERkIxv5FtNGgUmc7e8Cw4caIrguBN+Y2ozqPvDAJiQ+TGfWq6hqPDYDYjsZ0aE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8BmXDLe;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F1C606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 23:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8BmXDLe
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0481b35c9so2558025ad.0
        for <linux-watchdog@vger.kernel.org>; Tue, 08 Dec 2026 15:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796773158; x=1797377958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=23NgKFABc+WK4VSie064CnXr7Di0pN/M9Swn4iiB148=;
        b=V8BmXDLemSBxbYJKB59rUezwp6YT+Do7DVFoAKEIxT/4QXv6+yTGPChT1jqSv5+Bth
         P+ZZi/El1Eij2VVglg1LTdFu4ixYu1nANBcrsexgE5tJdeagylV2QXGX6RKYibXLuuBF
         w4Z883TDaRI6E9afLawZVCnCvEmP4tjNeR4/BT76tRcAyaqspmhFEbUQ1gnnfEonPlxH
         2yvcM9Q9GTrTOLaxBZ7orw0aCJBuqxW1dLZpEWel2TMav8LPLsrwHVlwhseAm2R33+Dq
         z4xwqLCsnjsK+flhoUJJFSjs2akyDa7y7na66Lu1Dola6Y/NROpiVjn1cvUhgIsd8fjf
         wgXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773158; x=1797377958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23NgKFABc+WK4VSie064CnXr7Di0pN/M9Swn4iiB148=;
        b=HvaUiQVP+E8O8HSQXfv8z3ci9kQIMhvSXzX7rHnYAzLVQMa+v9iUtcbfx2ZZOPR8F3
         lRvbHXh6fC20FKMeka7HiDO+s0rH939KI2S40bj3/0aEqx7y/u7ZEZCcEMnEFhM1MPwD
         MXWP3fQayX7mAIy8fWkslwut0btDmJzy00ruwY1gtZEOwH17VrtUvMygky1oPSGE039O
         AdTVQDRe3H5thCu2jkvhjJpPI8ogr+6/nU6O+GmF0sRIBk2rzfwAfC/y9kFZdUikHxe3
         cK6XrQf7yYdfbFkJRaEzqZdqMSVGsC3JZ4ANng6P7f5Qxm22Q2cOOOLG8cVtA/5S92Pi
         ka0Q==
X-Forwarded-Encrypted: i=1; AL+hErFpfSFwKnorLGs4BcjKboiJaoejur+co4jG6HzhNYerRdUvlqzUwFZx16/rGln+h6OM2qoLvaSKQDM4ouxkmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1FQ5HAroGpru0pe67ZEWgdFAN6r45c3kWEKpiGQT4MLwzfcAN
	fYOHpJISelnJsdgk/HIzl7PFO9H0tnsu7PWCG0VkZLN4mc7mTyiXtyloA3AHqw==
X-Gm-Gg: AZFdTZedf1/ikU8Dwr9d5dJFgB7yGVn+d07OyB9Qe1HkG0KEbBsQjbMBzISuUO7y0Rc
	oef2n4X6ai8jIrg6IITM9PPqli70KUeG1xvY5RA0wQgZC8mY+Cy9bgfSe/431ls4wv2VO3UjEfW
	6xDsd3jTmJ+WKcUcblZQn9/wnhxm7gMeEnMCgmbTEt7kHRsvoCAjb4q/oGZwo5VdeQsxNxxXK+j
	Qj/1xiyrovOpUZckdalBSwzloqHtw5qcnnLO1Zed0lajFHBZvK99pw9ITGlrN8BNKPQRGRv1ysU
	2xUvlqKXD9YclWC9Lyf858U7dJ9U6oqw7NbfXuV1KcE76e91VIvyZTNFCujGO4qEFr2fdQUlYsY
	Llk7iKtABH9jAXBkWXOB/ERalNQX8wKZC5fjTO6VQD2FKEiZEyAi13BI8VRSxLCnBJ6oTlmdIq4
	Q8tzmY5MqG6HJx1LgbtnckaH0BZ7ACiaUe7gR/oR2BvFdskgBrjQnD/RHSKnzYrLK7GL/CdFPOM
	nRkFr0nkg7YURZaRaLILyqvEuZLWjlb+s1P1waVz0MJVJzu4Myfn1606IAi6CWo4E9T7Fdo+Jis
	LAkFV3yop2JkpvRkExUSFJgbN8otCCu6TspYHQvs2KCmSasJ6ThAJ8m5r8G+y3gYAqY6Qt0T3TK
	7gOGl+fGc7aGAyfWmvZ4k9yH5W1YyoKiuJShHDP3d21VgSunNlU4Lu+xnM9Bii0sFKXuRZDAEIP
	xYGg==
X-Received: by 2002:a17:903:46c8:b0:2f2:93e:717c with SMTP id d9443c01a7336-2f42c34b5d7mr8235685ad.4.1796773157532;
        Tue, 08 Dec 2026 15:39:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33472dsm3707325ad.3.2026.12.08.15.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:39:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Gabor Juhos <juhosg@openwrt.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH] watchdog: ath79_wdt: don't leave a stale wdt_base after a failed probe
Date: Tue,  8 Dec 2026 15:39:06 -0800
Message-ID: <20261208233906.194386-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ath79_wdt_probe() sets wdt_base from devm_platform_ioremap_resource()
before getting the clock, and never clears it. When a later step fails,
devres unmaps the registers but wdt_base keeps pointing at them, so
every retry, such as after -EPROBE_DEFER from devm_clk_get_enabled(),
fails with -EBUSY and the watchdog is never registered. Unbinding the
driver leaves it set the same way, so it can't be bound again.

Map the registers into a local variable, set wdt_base only once nothing
but misc_register() can fail, and clear it when misc_register() fails
and on remove.

Fixes: 09f5100a592d ("watchdog: ath79_wdt: get register base from platform device's resources")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/ath79_wdt.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
index 02783c1ec526..f1ba76e4645c 100644
--- a/drivers/watchdog/ath79_wdt.c
+++ b/drivers/watchdog/ath79_wdt.c
@@ -247,15 +247,16 @@ static struct miscdevice ath79_wdt_miscdev = {
 
 static int ath79_wdt_probe(struct platform_device *pdev)
 {
+	void __iomem *base;
 	u32 ctrl;
 	int err;
 
 	if (wdt_base)
 		return -EBUSY;
 
-	wdt_base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(wdt_base))
-		return PTR_ERR(wdt_base);
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
 
 	wdt_clk = devm_clk_get_enabled(&pdev->dev, "wdt");
 	if (IS_ERR(wdt_clk))
@@ -273,6 +274,7 @@ static int ath79_wdt_probe(struct platform_device *pdev)
 			max_timeout, timeout);
 	}
 
+	wdt_base = base;
 	ctrl = ath79_wdt_rr(WDOG_REG_CTRL);
 	boot_status = (ctrl & WDOG_CTRL_LAST_RESET) ? WDIOF_CARDRESET : 0;
 
@@ -280,6 +282,7 @@ static int ath79_wdt_probe(struct platform_device *pdev)
 	if (err) {
 		dev_err(&pdev->dev,
 			"unable to register misc device, err=%d\n", err);
+		wdt_base = NULL;
 		return err;
 	}
 
@@ -289,6 +292,7 @@ static int ath79_wdt_probe(struct platform_device *pdev)
 static void ath79_wdt_remove(struct platform_device *pdev)
 {
 	misc_deregister(&ath79_wdt_miscdev);
+	wdt_base = NULL;
 }
 
 static void ath79_wdt_shutdown(struct platform_device *pdev)
-- 
2.56.1

