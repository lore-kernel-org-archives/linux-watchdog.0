Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296658;
	b=TaYsT+jF+h3kM283hdiDQdSJsO9Jif6H75gAKVYfjnmBR+3nsu4bGLFMLV1PaAL6WRGu
	 ifFhATv89/wznDaxucFOCU9AMJ7rrbDr9OIHCvGA0E4G1WkaMA7X4Kibfxcbz1otKfFig
	 IdWIOL7/dAdiOpI9Lj4fTmuhXSYulrEijJe4TTc3wCkGAfaJhA5mU7ZZkadOBf/AqzfK3
	 qJ6p4gyCYep51S3udE8A35dg9GlEfM9h3dfGgJR8/5PBgfZGwAcQI+kSW7PwoBDjwh9/M
	 P3+K/j6Ka1vAzlCqRd4cALWiYwBpyh61rvhcIPWtxk7KEjbhZJW1AIbab7Te5fUFVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=muASbcrwD1Jh339+lLtC8jROXYrHRBpr2o/ChdbKFt0=;
	b=vlnkeiudWCW86I41papWlfEUyaKXsAPltqBHCbU+JFttmORVe148qqTkf0RI/YgTaOfB
	 jISs9xr2mc8DjoktfJbuMNL0/4iqOZRdqCutLDXTRWz3Kd0Lz1PWBUU0ijILk5ZlVvPcz
	 zinGqxVHGIuLXPKmHh/fequqoRci7tmyR2Vol7iq2bv8yJI+534LIK4mGra3yb4RfxbcN
	 BYNLpOWwjg3eOdI94Ox7ab+OO1TqQGeAKnaTITMJf5Y03IeHtrjaPQmFJMV1sl41bxFpC
	 G/fpCsnh5XiEUVIjgEVZ5kwSnypJEpuZ1v88UhK6iH7Pdjqn+sQTiO4iR3i8mJ/VILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TqEd5jo1;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6D1606A31A;
	Sat, 26 Dec 2026 14:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TqEd5jo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=muASbcrwD1Jh339+lLtC8jROXYrHRBpr2o/ChdbKFt0=; b=TqEd5jo1msHsai0qVFnt+sDOMV
	NW8x+o2z8LkTrxfyvGsAblVrZXAFddPql+qzkXeBAOBonfTvZCU2gHVXsSIu52QWMTLXABcOevsXd
	ywcBla0hD4j04XUebPgz7w4oLyGONXC5JW8iNRwNQKhJVQbT2xY1367GJUZJN5JMEm22rl9nPERZj
	gXfBt/Czk8TlHnmbriD0dn0UCvb16ji7x8RemnQ4eickVqGB1HheSCmqnC4bPm5nkJ7JRaZXUkArs
	fmNC+JP1/60wctO64K0u4fIjwrq7j3T5pJShnG/VqrSUPgBPfp8u/qfCV52apFxmLkW6rWAoW/rrn
	gME4knOg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT6k-004jCb-08;
	Sat, 26 Dec 2026 14:50:54 +0000
From: Emfox Zhou <emfox@debian.org>
To: Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 3/5] watchdog: msc313e: allow building on ARCH_MSTAR
Date: Sat, 26 Dec 2026 22:50:02 +0800
Message-ID: <20261226145004.5-4-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226145004.5-1-emfox@debian.org>
References: <20261226145004.5-1-emfox@debian.org>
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

The M7642 uses ARCH_MSTAR while the MSC313e watchdog driver only allowed ARCH_MSTARV7. Allow ARCH_MSTAR so the existing M7642 watchdog node can bind.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/watchdog/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9123f72b2fae..c56bba8d8329 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1150,7 +1150,7 @@ config VISCONTI_WATCHDOG
 
 config MSC313E_WATCHDOG
 	tristate "MStar MSC313e watchdog"
-	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on ARCH_MSTARV7 || ARCH_MSTAR || COMPILE_TEST
 	select WATCHDOG_CORE
 	help
 	  Say Y here to include support for the Watchdog timer embedded
