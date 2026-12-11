Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974780;
	b=BfXx3dinVerwoexmmnCaEuqUfQUGtC3oyMXM4/xsPHFASCgPRI1zFkHtwZbod+TsdGNN
	 Q/EKU+npiaCo9w6FNxy4hOPfg5e5a1iquPtZj/P0rjS7BwwZBznwQLyUWSDMbpBwOlsub
	 G0PgIbNpaGeYlVzIpIXaeDJQF1LtL4SqX0Doq0ilRbFZszsmVwK5kAi5zW/JAhsSVgQVA
	 pBfK8ZPtn8HBd/Kr07p3POyTUJ2bwEVoA8mcXKqdwxqxvpnNIR9qasDq5Ku3BtUYh+emg
	 6Mt6tZbIrSoFBQ2a8+v69Le0HB+jF61hEpKZseRdCJ6guEsm0Fc9dlBCvQhCAZySGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rIBCvHvt55qcM2mo+AlmdNUqk5dTyE5W+Ei1gYN3JKA=;
	b=ghL8eBBYJir92r/XfsCkPF+vsQjPbDTiMgdf7WzB45oeh6ess7GcrE91hEJWrlrb5a0r
	 CYk4UyMfm8xmrMThNNEqDRALorsYMz85Q6DQT+V2FN9FXMX2aWZp3XhwB2xLaBNxClyLl
	 Z8la/eVw11oD2xa26i4e5r+2zRRt/uqcLUkjmOzdiq0b+GpBlm78dHyCayAjGNr1Xawl9
	 TeDWNAa+XUYYxiCccGVF3s/xnIlPAbq/cI+WOXF4fQL6SX+ZSMAKr+tVjqS0+/UXy1Eix
	 Hkie3dbZrBhtdVi6kubnoEOm/0hcypbb2Eh1r+12EGNjLlRZ4dze9eapiI5FiErkAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GECZOJpV;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1221606A31D
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1221606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GECZOJpV
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so251867b3a.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974779; x=1797579579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIBCvHvt55qcM2mo+AlmdNUqk5dTyE5W+Ei1gYN3JKA=;
        b=GECZOJpVHcR583xIfLt6xntqI3nq0qtzEQX+vbWY8xHT5uMIvdJIXqMlGmy5wMkbk8
         SH8irF8g6Loa/1XMbIOPRyskEJBDEONWUnXV8dYvzV4CXGCjuCbWZ7RG0FETtUaAvv3P
         4QT8VYZQjRVhYo5xYjGOZ+waPM3w2BGrCu+Ax89s5+VlDoTv0EcjvAqcxda6m6FZxhBy
         DmNNTbFwjXKP8Q4RM7YDVqTK6dOhwLRX03TrTnn25vcGn//ajjnRGsWzeXsfvtdtQQEN
         KeQA3rqssZDnbq1xwn90NEqMgNRDeNDrejTN8y0v3yOAkwMoEeqa6pp1eqX31SKO95i2
         TiGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974779; x=1797579579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIBCvHvt55qcM2mo+AlmdNUqk5dTyE5W+Ei1gYN3JKA=;
        b=MIR/gE3DTUxR0cxn/p7UaojfHYjIpiSTr7Hahw7rbQj0AXnjeN4k/Enscnw/uD4rYb
         cqp/yL+BZUerQpSzK1flKgA5yUQztB9bJFNVoyMbSjzDeW1kIijKNKfIJ/o/q3vil35H
         Hg4adPQZJqM+0mqoehQUT5QtaHgSJVn+PhlrcfIRqGl395huarh0HtLDd2GpjtuuoBi4
         EAqxBXdnD3m87EgyQGT18Rxl85YFaEk5pqcRlZjndt7kToCd4M02Tvo9fihFG/pPUKbF
         t3QwhvzA/93gNw/3/QGuPd7b1XpfPkWqgnFbXhUzBMLhW/un7caJPDfd2ThgDSXgU7kh
         2PYA==
X-Forwarded-Encrypted: i=1; AL+hErGNq+5qneU2QQLYfEgJWsGTLYmWHHlDZjP6h/atylKCuBV4VB5g/1CKvelweeFYj2DFRPXl2WxyGnkSoxzxaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDanenTWoW3Ac91GMGskWREEwjWjGSZxFjxEayrkiUHenJoI1D
	j/FzE5NFjFWmK+Txyi2KpJFpiAeYe1iO3CliVFr/ydFP/r731S4IlUYE
X-Gm-Gg: AZFdTZd3qw2gwEC91c7aQNgkys00UgkeJ39EP85O3PtuD5dHWsr8kmqlQqmtQP///8U
	XHe7f23bSuIeK5mvp/G8UlutjrBEmSF/qSp6L8sdqhzz4d9NQSLB71ZipLPE2qhFAKCG7sx6bvI
	nd8wgiRoL59SX9oR3BuUU/nJdwfv1lWydACUveGlhXOJX+Y13RozeNRvCOeNIRooQDDc7CQCNRq
	2lvRQjekAXGR+wxLHg0sVJFKnXWuY+cq9WOB24d6sN1Cvj7DwwaVUyzipUzByESsMZO0s8G6bPr
	B49NeMfvhyBt8pojYx/7LwVadFIMBbY5bqd9poo+ZXntsRH5ZmGjlCTu0OSNnxRaNOMYPxIyVWw
	+Xr+o96z+Al44O/Iqcd6YuA1S3J7I8WRGEqzes8HeAESVlV9aNgMnNeBJInvZZHBrYvRvgmdbor
	9rrkqh6U0N8StmJW59JPDEvsgiPFaikLaQ5/H0rxOCKqNw7M92wWwIgIVqKEAxN66Iitrp3fei5
	uhzCPZFeApeOQKNlwbMsxFWDVMeGlUah+JBA8ZaUhtCn5VNtJMJlm0UTPDFhRokIlUDNC6mD5Wr
	SNBjB1SKj+Pq22hHpErUFNjLir124NWMCEZFDmeAvYpO1XNBVOUuV/WIL3Svh+e1HwvNW6IKOBa
	9w++MIC12diVmo6xNPE6FB/ZoVRHB/nsmXtoYx9i0IsFBGW039ZPuGugSWix835axP+zf+X8boq
	bxSDFb2RkH69bxtDHpOtx0yH1YQe/VUTJ9+e55OxefGDPZQVbcNkRX2tSjmh0=
X-Received: by 2002:a17:90b:314e:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b8ba695640mr1612556a91.17.1796974778978;
        Thu, 10 Dec 2026 23:39:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:38 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 4/5] watchdog: orion: Use device_get_match_data()
Date: Thu, 10 Dec 2026 23:39:28 -0800
Message-ID: <20261211073929.976110-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073929.976110-1-rosenp@gmail.com>
References: <20261211073929.976110-1-rosenp@gmail.com>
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

Use device_get_match_data() to fetch the per-compatible data instead of
open-coding an of_match_device() lookup, and replace the of_device.h
include with property.h.

Also drop the fallback to the first match table entry. It was meant for
the Orion5x and Dove board files that registered a plain "orion_wdt"
platform device, but such a device has not probed since
commit 92d4fc1a1f56 ("watchdog: orion: Introduce a SoC-specific RSTOUT
mapping") made orion_wdt_get_regs() pick the RSTOUT mapping by
compatible, which returns -ENODEV for a device without an OF node. The
last of those board files went away in commit cfaa75f0c08f ("ARM:
orion/dove/mv78xx0: remove all board files"), so the driver only binds
through its OF match table, and every entry of it carries data.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 6763e78b4727..51a142f33dd0 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -21,7 +21,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/of.h>
-#include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
@@ -598,7 +598,6 @@ static int orion_wdt_get_regs(struct platform_device *pdev,
 static int orion_wdt_probe(struct platform_device *pdev)
 {
 	struct orion_watchdog *dev;
-	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
 	int ret, irq, pre_irq;
 
@@ -606,15 +605,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	if (!dev)
 		return -ENOMEM;
 
-	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
-	if (!match)
-		/* Default legacy match */
-		match = &orion_wdt_of_match_table[0];
-
 	dev->wdt.info = &orion_wdt_info;
 	dev->wdt.ops = &orion_wdt_ops;
 	dev->wdt.min_timeout = 1;
-	dev->data = match->data;
+	dev->data = device_get_match_data(&pdev->dev);
 
 	ret = orion_wdt_get_regs(pdev, dev);
 	if (ret)
-- 
2.56.1

