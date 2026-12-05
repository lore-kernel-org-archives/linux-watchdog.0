Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496723;
	b=QGSzK0ZQIp/4YHgQvcIYZQA2ypsneU7UVEK6XxSC8ILAFZryw5XwPNMq3jlcQxBvxnD8
	 hMYZBSsyc9Yhano/S3cn8FgOgqunTIM92Ud8pos0MRUwKvtW40YUh13mHgX7Ww1KaGvVz
	 n/HlJwATxMzSSmvptBbGdWirN7bKXVCnrexgHDEJ7B94gAVXHPA70N9CZnTVcJ87Nrval
	 Jk2tqY29A87V92GaXr4fGvabOgXoPHWBExju6zzWwxvnRGpWLGc+WIKFY4yIDxPE/ZqSV
	 gEZXWxCJ5y8HCSXnRAl9iB3v1kvwK47fiatK2U573bDyseMmukC2fqMvH/wz63HwC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496723;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=cjjL3La8Et72z5OUwgYsehksVsKi/BjP4DJP+OZbgsw=;
	b=jEA2wRGq79TsM/RLUr90Sjhh2vmIB+IZv5wd5flT9/LeOYqj41Fj4ZZwFlsLfjFX45v6
	 OmOrTOpKkOt4+4OL8RLGKSLGMJ1z6tzfEr089uWOnlTkrMljE22WgUL+K8jKMjDOPXY2D
	 Zg1jH087fuiUZnFQza9KKfla1R9Hzmp8SHns4M6GiRLm5x2ZNy2tra9Ew5Q9YkXnokWAY
	 Y83uRhvcwipYUTHV5SApZUiJAN/WpErhm6x3SQ2cjQa3BzTV4+0l/CAouspdcOK7P3XE8
	 hTul9y5Pr40W8pRtEFTGfiSVHpIVJ5amTBXSfn6QjA9o7msE2R5+iiWxKxv01JhQ2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Kxzbdeiu;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BC9606A682
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 18:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BC9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Kxzbdeiu
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ZrTWxIYFgyb4YZuraxa7lk; Sat, 05 Dec 2026 18:52:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZuraxWfLVI1BWZuraxkQQD; Sat, 05 Dec 2026 18:52:02 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b145d52
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=3su6n6Lk4VHeWCuWlqsA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=cjjL3La8Et72z5OUwgYsehksVsKi/BjP4DJP+OZbgsw=; b=Kxzbdeiu5TkovXN6hdMqt0k21b
	wQ32A0iPlZJwTlAeUD+NLTN4Fk2GQOkbwPkBNZU9uYcqM/P/uDn10vOLBrBeij6jQJDMdSrdWM8XG
	LsqtlK+csQWByoxUgv6I0TGKlamJUEAw2DMwHXUZzd+CpVUEj9JpKRjBy1tvE+wJTjCtDtXxFfuTu
	ZBQclXNmR1DSs7HdNsVaGoxSWc+ky0C0KIWVslUjE35mi1EM3VZrd7b/viHnGWxhjB1uHfnU4ANmr
	fXMfBcPsZ/G2/ytWHmPe2Pltm2/g9bf8/iKPBLZOZjzm53cmWKJT5XOAehcev8zt85gUfgfeWi/w1
	kg6iASwA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38526 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZurZ-000000015Wt-3tmQ;
	Sun, 06 Dec 2026 00:22:02 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] watchdog fixes for v7.4-rc6
Date: Sat,  5 Dec 2026 10:52:01 -0800
Message-ID: <20261205185201.4018247-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZurZ-000000015Wt-3tmQ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38526
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 53
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMY93lK8OisEPxLfOu23HB3Cqz/PjaKSwGSkOYv7wbERUXWI6IHw7r204OQESYpiuMU1d+s5DzeAgIVWfLGgfqiysv8swsBe40bv5lP2e5AMptxe1MQO
 PclrdjgD+dH3q4ZIdVEgKdlIHqCBR+bBXtbDXXG39Y+v1LBDCUprVpnFbXOsK2YPoUGETnM+5mwFKlydjJSEjbX2AGkkmzLyGPkqlMgoMbnFLQo1Uy7bUh5o

Hi Linus,

Please pull watchdog fixes for Linux v7.4-rc6 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc6

Thanks,
Guenter
------

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/watchdog-for-v7.4-rc6

for you to fetch changes up to c1d35f712ec3984389b44e518576c845452bd818:

  watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation (2026-12-03 17:04:01 -0800)

----------------------------------------------------------------
Watchdog fixes for v7.4-rc6

Bug fixes for the watchdog subsystem on top of v7.4-rc5:

- arm_smc_wdt, bd96801_wdt, ebc-c384_wdt, max77620, meson_gxbb_wdt:
  set .owner = THIS_MODULE in watchdog_ops to prevent unloading while
  /dev/watchdog is open.

- atcwdt200: select REGMAP_MMIO in Kconfig to fix build failures.

- npcm: enable clock before checking running state in probe.

- sbsa: evaluate MediaTek WS0 workaround after IRQ fallback.

- rzv2h: use 64-bit arithmetic to avoid 32-bit max_hw_heartbeat_ms overflow.

----------------------------------------------------------------
Ian Rogers (5):
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Lee Jones (3):
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
      watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation

Pengpeng Hou (1):
      watchdog: atcwdt200: select REGMAP_MMIO

 drivers/watchdog/Kconfig          |  1 +
 drivers/watchdog/arm_smc_wdt.c    |  2 ++
 drivers/watchdog/bd96801_wdt.c    |  1 +
 drivers/watchdog/ebc-c384_wdt.c   |  1 +
 drivers/watchdog/max77620_wdt.c   |  1 +
 drivers/watchdog/meson_gxbb_wdt.c |  1 +
 drivers/watchdog/npcm_wdt.c       | 17 ++++++++++++++---
 drivers/watchdog/rzv2h_wdt.c      |  6 ++++--
 drivers/watchdog/sbsa_gwdt.c      | 30 ++++++++++++++++--------------
 9 files changed, 41 insertions(+), 19 deletions(-)
