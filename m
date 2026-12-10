Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909057;
	b=SdtvrNP8qLGgglaO7p5V4VCoq9qjtWmtNSUmhvfhnPeHHFqSf7AcFwSPrl+p3LaKksfa
	 G1clcJAy2yW+CtpB1NMgytX7AY8lClke+ZxI1MEFp1BXFRMPjwkMpk8k/TH2xyW/sI9DQ
	 InULvCUb01Z+J32S/5115+LJS6ST/7ywDVh2kKnuk1qvu3hVoo7/Zrmucfex3MMa2yaGI
	 Am/4s0ndpplJiCCSb5XoY9dYhBndobixsnm8bd6v+61efAOy9nJ5OcK3ispNspsn0SGOJ
	 a/CgcTpQhlmfsjp+/hntW+dQZfj7xtNqDD1mWmzlL/u1L0r2r6T8kZFarbRx4tNC+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909057;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W33EwOspgVwCKlnPXCG8PNiEaLcxmNOTvp2lheAx9DI=;
	b=JWGrWnj2LZCjiA1NGF7rNEQYmKMKr/tnGp3fsli48PakEjMXTvWB22Z8xID/cRhukACi
	 6n4QPSzXgkoPBeI2EyEQEpuyzgk/HlO8ziONcwf7YliN14yMmigNB7cktkeu94p+gQMb6
	 nXligNCTHI+Gp8w4WNz50kuw7GeiyizZxaTnXPQvvkxuIU1Fh32WFvOMheGn2U8iA6N/S
	 UB2HDlCa1hGviFqGIPEADsLLQvjXwnM7/ELKlibpoloZw0cAjxLuy0bANu3XYSIqKx9Qy
	 ldFBOTh68nO+/NnSrow73q9Z2gKrxRf54TlnuomFDZoguhyQ+2237Ol3QM+O5eN92ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B440606A68F;
	Thu, 10 Dec 2026 13:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B440606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=W33EwOspgV
	wCKlnPXCG8PNiEaLcxmNOTvp2lheAx9DI=; b=ckb7HcVvKewV7WBB/hJi1k5c2g
	adyPGGHPCE1uH6wy6NT6FVLceKNGebp2u7HifRqx/7Ow9eCSfVf6rQ4xUO0g2BHd
	gpl/AFvtVA6EQsm7uEv6c/IY1EPQceINemjTDKAkDqn5D59pMTU1mMqsnpaxE/Wu
	foXimCcbZVIr7wwi8=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW25HgpxprldEeAA--.22304S2;
	Thu, 10 Dec 2026 21:23:56 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Craig Lamparter <craig.lamparter@hpe.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] watchdog: hpwdt: Set parent before initializing the timeout
Date: Thu, 10 Dec 2026 21:23:43 +0800
Message-Id: <20261210132343.10678-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkAW25HgpxprldEeAA--.22304S2
X-Coremail-Antispam: 1UD129KBjvJXoW7urW3Gw1xKw47Ww1xXw4xWFg_yoW8Cr45pF
	Wakas0yFWDKrWUKw45Ja97Jw1rGayfZasrCryDGw1F9rsxKFn3Ary8CryDCa9FyrZ7AFy5
	XFyUt34UWay5Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvj
	DU0xZFpf9x07jnPEfUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUDCWsZa9+5IQAAsT

hpwdt_dev is static and keeps its parent pointer after device removal.
If the PCI device is freed and another device is probed, the next probe
calls watchdog_init_timeout() before replacing that pointer. The helper
uses dev_name(wdd->parent) to prepare its diagnostic messages, causing a
use-after-free read through the stale parent.

Set hpwdt_dev.parent to the current PCI device before initializing the
watchdog timeout, so the helper always sees a live parent device.

Fixes: e907972be381 ("watchdog: add error messages when initializing timeout fails")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/watchdog/hpwdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/hpwdt.c b/drivers/watchdog/hpwdt.c
index 8af1fad2de0bd35aae80f24ca11fd9ef39c62eb2..22deafcd778dfa9ce07bf271eed89c7ebfa8dc19 100644
--- a/drivers/watchdog/hpwdt.c
+++ b/drivers/watchdog/hpwdt.c
@@ -339,6 +339,7 @@ static int hpwdt_init_one(struct pci_dev *dev,
 	if (retval != 0)
 		goto error_init_nmi_decoding;
 
+	hpwdt_dev.parent = &dev->dev;
 	watchdog_stop_on_unregister(&hpwdt_dev);
 	watchdog_set_nowayout(&hpwdt_dev, nowayout);
 	watchdog_init_timeout(&hpwdt_dev, soft_margin, NULL);
@@ -355,7 +356,6 @@ static int hpwdt_init_one(struct pci_dev *dev,
 	hpwdt_dev.pretimeout = pretimeout ? PRETIMEOUT_SEC : 0;
 	kdumptimeout = min(kdumptimeout, HPWDT_MAX_TIMER);
 
-	hpwdt_dev.parent = &dev->dev;
 	retval = watchdog_register_device(&hpwdt_dev);
 	if (retval < 0)
 		goto error_wd_register;
-- 
2.34.1

