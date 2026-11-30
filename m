Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043824;
	b=Mc0Ym07QG0GVIKwlkG7loMParxFfWlQWPMMUngY9rfUXUev+XV/Ue32nlusV5JhQpf2n
	 /GKK0dodvVXbPomyxDolQQvbbHb/R6V+8AwHcBnKJgcxs6nc2sshOfg08GxFjXuSJVDpO
	 d+qOnuZgbhnveRro2Nk1Zq0lrKC5XkgDU4sRiJJ91RJVO0rZfzXHRvGusAVStro1vFwZ0
	 v6rDHxuQmVB4XknkeOMIdByzNVYByY+nmG8OAqkgWsDcxdeqWHM9tJ2M3I3phQA45CQH2
	 Sd9dmRSaSpcjNxdoUn3BAF4haQmoaDivEMJzq+2lBDPWCleZew+Zd2gfGSNeZVzVfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043824;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lVsyAif2mp/pML6kvMV4ufiqigGs925k0NjU+A36D7E=;
	b=Wo+eSIs1ubCP76I5pzVGR0ERdKOHd9RBnfBvD60wREY3+eMPCPAP0VD+l3wzQZ9K2uoA
	 3VkJy5sbrU9aCctwzjyAn/6uLYqXnj7d92cwHdHRBM2td8StovbtWplgGWV6aX50aYfp/
	 tbN06J6mIKLhz8jBRUp2/QfKiH3cyHjfTPsq3on3PxCKEi6jZ8tWFU9uPeFzN+cryB+4O
	 u9ZZF/ajqnC/aSmlLhORrgaOJwfDJkWBs3BFjqnumVV1O3qWgtIMbx0j1zx4bPLpLm5sq
	 jLRWjq1mk8hO45bv4lBJei2es+bHRmOub1jdvlWIMkWB3/1MOMnrHO9Nlm8j7703oVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AXqIX7jX;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F620606A683;
	Mon, 30 Nov 2026 13:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F620606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AXqIX7jX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lV
	syAif2mp/pML6kvMV4ufiqigGs925k0NjU+A36D7E=; b=AXqIX7jXzq24uqStbG
	mRNwHX3pI3JjVqV1Res12T1rYr3Ek3bO2G/PmuuBQifYLoC8ryRYg4vrXH7Aq2yn
	LJVYZo+s9gSdMOooPQm6WXVbE/9VGOJRzO13v5lXZI+hSGXaZUmmm13cUAMFBuiP
	McICFcUeTN+kJDbCta9sCh+EE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f+D0cw1rQBiMKw--.49574S2;
	Mon, 30 Nov 2026 21:02:45 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: wim@linux-watchdog.org
Cc: linux@roeck-us.net,
	cl634@andestech.com,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] watchdog: atcwdt200: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:02:43 +0800
Message-ID: <20261130130243.78456-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3f+D0cw1rQBiMKw--.49574S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryUZr4UGw1Utw4kXr45trb_yoW8JFWrpr
	W7G34jyrn7KrWYyFW2y3s7uFy8Gas7tFW2ywn7tw1Y9F90kFyYga1rta17W3yDArs3Jr13
	t3yvk34fJayUAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hU4AWsNc-UfNQAA3I

atcwdt200_wdt.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but ATCWDT200_WATCHDOG does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e4e0848ad046 ("watchdog: atcwdt200: Add driver for Andes ATCWDT200")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/watchdog/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f7d0a0c..9123f72 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2149,6 +2149,7 @@ config WATCHDOG_RTAS
 config ATCWDT200_WATCHDOG
 	tristate "Andes ATCWDT200 Watchdog support"
 	depends on ARCH_ANDES || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  Driver for the Andes ATCWDT200 watchdog timer. It provides access to
 	  programmable reset and interrupt counters with clock-source dependent

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

