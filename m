Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095762;
	b=s1ssJkIekPaa7yT4s2V9HfD7q3Kpt2wp9OJzNRoyO2AxOXw5bt0lEW6e+IL9ku4gK66/
	 0Pg3RLTv2b03GfmX9Z0Nywnzwsxo1pBfOkZqf7iwbBONx4GxHa+iE9/CwIvi7gmj/WEhr
	 pS1/BDR+AbPilgftEb5rEs74cHbawG6giAjXWKdu7sgnLZwfBizZKY7nVQbSYQW5/1NeU
	 FAWMtphPAgUa5C0pbiliGd5WFTYMCZPc+Waxm2pI1BtvN6fqmRFzT/SLgf4fhSYB0Fwoj
	 zfAPo5AYo2WWMnD3dPT95lBrp15VkLbcHb9sEgloMWH163v5HNTptShFn4ML2KJ600w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095762;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Z/v/yF5poJbPqh4Fqa0TiDAdRusI+kGFjvEc4X/09t8=;
	b=SBFvU5n/t7YHVgcSwzvqq/vsoD3cCqqefztAvYPNBxZC3QJHjDwSF4JEeWQbEmzxNCo8
	 8i1dnIlS2lIMtFlTzzQOtk9KF92p4ZliA+BJTYBgSns5JRPRd+48b/K1oPY50BAZB/2P+
	 AjwlSqpWJRCpDf4+cJxb+fFq6sjjpoTm/rz65vHeVNL3B3fRFomQYrDKC5nFekVw2N5P0
	 qLqp7wLG4Kypg6bYWZZdPBG38AFiT2MSyowOk9s9AcEpZU84F9Clu53KP4yh1L8qGRfFf
	 iy4pBMDc3wvaiDc9IMdyZeN0xjuNdkWX6FcKaaC5QalHYZxjxiIzgeEkdKAfmfAIpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Z38DRwqK;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD7B606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 17:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Z38DRwqK
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id c6mixZBLeV16IcQhUxUV8t; Sat, 12 Dec 2026 17:16:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQhUxUFaXxnYNcQhUxQ1Bb; Sat, 12 Dec 2026 17:16:00 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1d8150
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=Fx82gvPb8w-L41L_wDwA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Z/v/yF5poJbPqh4Fqa0TiDAdRusI+kGFjvEc4X/09t8=; b=Z38DRwqKRBhtzYBuHs8NehuIoQ
	huMU4LDvEw1XBxBp4xzZf0pkJgDhLULsi+p//PW1mr5/huEy+zAvrUEin1gA8FIIRsa5Q2LcV2oOJ
	yA7GQDTBmEhe2wNQANG+DOAACZ/Aq1p3BBzCxbxaxRl63aEzNhc49qc95ZpLc82QKcg1Gs9ySFJHT
	NE6EP3DuwCEq45Y6SkMsaeT6IFwB35A2uBhcjuu74pRYyIcTcuOHLYjWWpm72+cdduHyrJwxq0IQ2
	XMuvk1pFpezxE2xs99IxpXlXVFE/F+fQFbkz4tetEHtGO5UBlW69Ie6yW6YMP93i8kpJjGY7XrpUi
	f9nT4v/w==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49986 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQhT-00000001Dfg-3AZb;
	Sat, 12 Dec 2026 22:45:59 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] watchdog fixes for v7.4-rc7
Date: Sat, 12 Dec 2026 09:15:59 -0800
Message-ID: <20261212171559.3870798-1-linux@roeck-us.net>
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
X-Exim-ID: 1xcQhT-00000001Dfg-3AZb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49986
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGX4b0eMF5NH3By77NbyNwDAbwroVZUHBXCFKSBsTKRdk74GvwztDPeOLaBqBnjCGgohF3NkWINcjL6zqDhlOJYatTIg5u2sONWua7qr2p5hssN1L/t4
 zCsoStelgVLU1CguOzW3KVV/kvDb7uAe6FhX5gbQPCpO1JmNOvro1dV7TE1kHvqNk15tYFLoo3pVoVnT+6PYuwvBkvmkyKWvdV93JaM0zWAhVX9CwM21eckH

Hi Linus,

Please pull watchdog fixes for Linux v7.4-rc7 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.4-rc7

Thanks,
Guenter
------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/watchdog-for-v7.4-rc7

for you to fetch changes up to 08569b1a0aff7c6b1fee91a94482099b293b136d:

  watchdog: aspeed: bound the timeout before programming the reload value (2026-12-11 06:18:13 -0800)

----------------------------------------------------------------
Watchdog fixes for v7.4-rc7

These are late-cycle fixes for v7.4 addressing runtime PM and
suspend/resume races, unclocked MMIO accesses, integer overflows, and a
stale-pointer use-after-free:

- starfive-wdt: Fix runtime PM leaks/imbalances, stop ping worker on
  suspend, reload counter on start, and avoid unclocked MMIO accesses.

- dw_wdt: Manage the reset line across probe/remove/suspend/resume (as
  prerequisites for the fixes), stop the ping worker on suspend, and
  guard the shared IRQ handler during suspend/resume.

- aspeed: Clamp timeout and pretimeout before scaling to 1 MHz ticks.

- da9063: Stop ping worker on suspend and record resume keepalive.

- hpwdt: Set parent device before watchdog_init_timeout() to fix UAF.

- imx2_wdt: Request pretimeout IRQ after enabling clock and drvdata.

- octeon-wdt: Serialize per-CPU countdown and IRQ state with raw spinlock.

- sbsa_gwdt: Restore WOR on resume to prevent immediate expiry.

- it87_wdt: Remove stale module parameters from watchdog-parameters.rst.

----------------------------------------------------------------
Artem Shimko (2):
      watchdog: dw_wdt: use devm_reset_control_get_optional_shared_deasserted
      watchdog: dw_wdt: manage reset line during system suspend/resume

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed module parameters

Guenter Roeck (8):
      watchdog: starfive-wdt: Drop runtime PM reference if starting watchdog fails
      watchdog: starfive-wdt: Balance pm_runtime_enable() on probe error paths
      watchdog: starfive-wdt: Avoid unclocked register access in remove and PM paths
      watchdog: starfive-wdt: Fix runtime PM usage count leaks in probe and remove
      watchdog: starfive-wdt: Drop runtime PM reference before registering watchdog
      watchdog: starfive-wdt: Stop ping worker on system suspend
      watchdog: starfive-wdt: Avoid unclocked MMIO access in starfive_wdt_set_timeout()
      watchdog: dw_wdt: Stop ping worker on system suspend

James Buck (1):
      watchdog: sbsa_gwdt: restore WOR on resume

Lee Jones (3):
      watchdog: da9063: Stop ping worker on system suspend
      watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
      watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume

Liu Chao (2):
      watchdog: aspeed: bound the pretimeout before scaling it
      watchdog: aspeed: bound the timeout before programming the reload value

Shuo Qin (1):
      watchdog: hpwdt: Set parent before initializing the timeout

Yuanfu Xie (1):
      watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

 Documentation/watchdog/watchdog-parameters.rst |  7 --
 drivers/watchdog/aspeed_wdt.c                  |  9 ++-
 drivers/watchdog/da9063_wdt.c                  | 13 +++-
 drivers/watchdog/dw_wdt.c                      | 64 ++++++++++++-----
 drivers/watchdog/hpwdt.c                       |  2 +-
 drivers/watchdog/imx2_wdt.c                    | 13 ++--
 drivers/watchdog/octeon-wdt-main.c             | 59 +++++++++++----
 drivers/watchdog/sbsa_gwdt.c                   |  9 ++-
 drivers/watchdog/starfive-wdt.c                | 99 ++++++++++++++------------
 9 files changed, 184 insertions(+), 91 deletions(-)
