Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319047;
	b=EB94pSty8OFZXFl2Qf1duKCRupCBezUvbHdHtkkSmQcVQnOre9Wwed5Hjq2dsiRpC5YO
	 CbY4Wny7HL+ya8CF4OzdgAXgDjj34nB965MZOg9rqGv/owOSpAOXIL/u7BcHIVnHN9ZbF
	 FQPb0gIohElNiXECBodKSxoDVc3drrg4RlKxz4oe6/fwF094D+NWVUfeOPIZlpLPzYVIK
	 RjDbelr9ME9wFqlGQQ49x3XikJVX8Xe6WjJd5VMIEcMMAS/BSXkskbaDG0Lqecg+Zjp8z
	 jHPzoDYyIE7xVC9tiKyWBZmhQ/qmD8l56aIbGY1Jiv31HEJbWjpgEb7VBJA0LTACKMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qJG/dMb0eKBtrpuWxVYcE/tLM3cIBa/RvuSsba7GmBo=;
	b=jUhAMXhEXiRMAAuB5GJGIYVYOFccPRZ9D62lbPIChd5dKJpMqM0cIfQnlDAli0wREbSw
	 sNbVWekcWP5+9FBeM/7HTkB8oCvuwfTeYOcFGYJCVb+UxZe3fmbiiz+t0dgRFH+SevkQp
	 MHJpIkeINxFRhOUzoz3Ch+TWAK5qf0OEIzmyQIbLAM5D8Vy5HVEzSKReUwcrQqUW0weOa
	 YjILpmCdMF5qghUE2Hryda+RQFZoi9fX67Ua0kJYfpedWlTqzUA2gms1uCsLBx4GHW2QS
	 EPFoUVMm1e9f8mKwM7GUeEUPo3XRd4OJbP7sPHTGc/LHEJuyI92W4tisxENFWJtJs9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq9mQFme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4D9606A32C;
	Thu,  3 Dec 2026 17:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq9mQFme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D141F000C1;
	Thu,  3 Dec 2026 17:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319046;
	bh=qJG/dMb0eKBtrpuWxVYcE/tLM3cIBa/RvuSsba7GmBo=;
	h=From:To:Cc:Subject:Date;
	b=Bq9mQFmeSWXyFfOvY15U1R+uSze7jHmY//qnq2LsGlKthIEJuz2rU5kZ08QRj6DYR
	 ecAX/zi1LTQcS3qdaCiABZVADHpvWfAGCVv3+xCEjgjtOlJUPVDggB388n5Oiw4ol7
	 IDcMG08ptWnwH2X//PfrMg7VxIteTLyYqbbrOcLwPcD0NT/3lTmkEd3f/yKENdBHRC
	 ZXSJkhm+/1Qu/HJwFFrsnTpXywYXI3MKQ6GxKL5WY3HLrRE9cKBQ1nvSE2PZg7jzeN
	 Opvf6DEZdvJ0MvQp6++aq0zOwi4aYHYU/BJKpGyPJT/HaV1L+h0LLqV0wVWwJHf0k/
	 sccH6hOFX7Uxw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Aaron Plattner <aplattner@nvidia.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Al Stone <al.stone@linaro.org>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Fu Wei <fu.wei@linaro.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-watchdog@vger.kernel.org,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	Support Opensource <support.opensource@diasemi.com>,
	Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Timur Tabi <timur@codeaurora.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 0/6] watchdog: Fix High issues reported by Sashiko
Date: Thu,  3 Dec 2026 17:30:03 +0000
Message-ID: <20261203173039.1142495-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Cc: "Jonathan Neuschäfer" <j.neuschaefer@gmx.net>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: Aaron Plattner <aplattner@nvidia.com>
Cc: Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>
Cc: Al Stone <al.stone@linaro.org>
Cc: Alan Cox <alan@lxorguk.ukuu.org.uk>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Avi Fishman <avifishman70@gmail.com>
Cc: Benjamin Fair <benjaminfair@google.com>
Cc: Cavium Inc <support@cavium.com>
Cc: David Daney <ddaney@caviumnetworks.com>
Cc: Fu Wei <fu.wei@linaro.org>
Cc: Guenter Roeck <linux@roeck-us.net>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-watchdog@vger.kernel.org
Cc: Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>
Cc: Nancy Yuen <yuenn@google.com>
Cc: openbmc@lists.ozlabs.org
Cc: Patrick Venture <venture@google.com>
Cc: Primoz Fiser <primoz.fiser@norik.com>
Cc: Serge Semin <Sergey.Semin@baikalelectronics.ru>
Cc: Support Opensource <support.opensource@diasemi.com>
Cc: Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>
Cc: Tali Perry <tali.perry1@gmail.com>
Cc: Timur Tabi <timur@codeaurora.org>
Cc: Tomer Maimon <tmaimon77@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>

Lee Jones (6):
  watchdog: da9063: Stop ping worker on system suspend
  watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
    resume
  watchdog: npcm: Enable clock before checking running state in probe
  watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
  watchdog: octeon-wdt: Serialise countdown and IRQ state with raw
    spinlock
  watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms
    calculation

 drivers/watchdog/da9063_wdt.c      |  2 ++
 drivers/watchdog/dw_wdt.c          | 21 +++++++++++++--
 drivers/watchdog/npcm_wdt.c        | 17 +++++++++---
 drivers/watchdog/octeon-wdt-main.c | 43 ++++++++++++++++++++++++++----
 drivers/watchdog/rzv2h_wdt.c       |  6 +++--
 drivers/watchdog/sbsa_gwdt.c       | 30 +++++++++++----------
 6 files changed, 93 insertions(+), 26 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

