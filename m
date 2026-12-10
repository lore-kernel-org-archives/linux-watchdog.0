Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892737;
	b=q+WlGCWKcCaJhR3Slfe3wmuuSs+jQk1IaUZCNE2TqrqrRkzlS/9gHaldSr1myrsTg9Pz
	 iHOvsPVqOVGy3iML8N+SZBQzMOtdDMeFu7ex6aEeni05s1MY4OIuDC5Nxyhm+Wms5h/bK
	 mWaUIsbbVsjcmypQhkDniEpfPFFW6zwZMRzvn5jR8qpWE/S6AxchWRUV7bwPpqqnflPXJ
	 ChN4hnOJYoL3qjvTXbO2yL4fophbQT9rgWL2MYe0P6oGc+9p5eidd7QYoud9IHj+5MgMa
	 oaPrp8sPPxd+e7sOMBb4Oopy80fFlc0pqn1BywTYn2s1PNKdiV8ubP80s5AKt9wxcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892737;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=7EkS3RWYcPSj6DrrKlsE7YzmS3Wn6s/Zf0+qWw/BrB4=;
	b=oEmI1mCh8zixiLUdT0pxaF+05VdBfQx31g82odo/MdK6sUDqXCuIUmAujYa44IkAx+Ev
	 u2UD1IQsgXN836WVYTenflAwfHX1wowyQGyDVma4YWYQ5jK2tP6q0cXHepHYNXdbZuJn1
	 W5q+E5TAT1k36J8SPfKaOgpz9jS9h0sSV4Hiwz5/VPAAT8tG0YrLvKBFrq/mIbVFVwQJ7
	 coMqZEsnMVolAMwOUBdR7V/WADelqkRY0E3BfcRjZtvt7EpicrwUp4uYRk8ipx8mzpDoH
	 p6Yv/akNP8iTDBn+7qR6Mw5hkjxC9JqlICU+U+BsfuhSPPFucrs+dAwxfqDZikZHK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="A2tc/pRj";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDBE606A330;
	Thu, 10 Dec 2026 08:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDBE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=A2tc/pRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=7EkS3RWYcPSj6DrrKlsE7YzmS3Wn6s/Zf0+qWw/BrB4=; b=A2tc/pRjNq0GDn+qjI7Y9q22AB
	vbS0wmhD/trl0mwW64vFxd/ZBNewR8r7LzD4RklLGv3T6S+R5MWJMoFuNoX7yTt9nPbUOuhOxWl0Z
	wt0SaAEm+aGKxdHODxVxqubgY0UhHQnhYdoScBq/it5GuAjyaBZsNKkx0qox7bMGUID3o7y47SFrV
	KJXfbemt2wcI3QTL7zNUnwVTc1gJTD1A1fmXxzD4IwuD4qZDABzUqlnRLVfZ2eh+HLILMXssZDIY1
	LM62zQK5OsRfJ59NCsa0jwZi5FeS3pHHu91ACoDUjj+9FvyWY5JcCr0sG3psvAVLuFF63xOZpdXbv
	MTgxCxAw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZsj-000Poc-0g;
	Thu, 10 Dec 2026 08:52:05 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] watchdog: mstar: add the M7642 watchdog
Date: Thu, 10 Dec 2026 16:51:53 +0800
Message-ID: <20261210085155.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

The M7642 is the TV SoC that MStar designed and that MediaTek sells as the
MT9652.  SoC support is being submitted separately; this adds the watchdog
described by that devicetree.

The block sits at 0x1f006000 and is clocked from the 12 MHz crystal: the
timeout is a 32-bit tick count split across two 16-bit registers, writing 1
to the kick register loads the counter and starts the countdown, and a zero
timeout disables it.  There is no register that reads the remaining count
back, so the driver caches the timeout it programmed and a ping loads the
counter again.

Tested on the board.  wdctl reports the driver with the expected identity
and a 10 second timeout; opening /dev/watchdog and not feeding it reboots
the machine when the timeout expires; writing the magic close character
before closing leaves it running.

---
 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml | 38 ++++++++++++++++++++
 MAINTAINERS                                                     | 1 +
 drivers/watchdog/Kconfig                                        | 12 ++++++++++++
 drivers/watchdog/Makefile                                       | 1 +
 drivers/watchdog/mstar_wdt.c                                    | 156 ++++++++++++++++++++
 5 files changed, 208 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
 create mode 100644 drivers/watchdog/mstar_wdt.c

Emfox Zhou (2):
  dt-bindings: watchdog: add the MStar M7642 watchdog
  watchdog: mstar: add the M7642 watchdog

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
