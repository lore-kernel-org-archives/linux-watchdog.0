Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986154;
	b=QkE5xmSyo+9LthqkL2CeI9uiFhY/BTnptANZ8lozx+vwD7RXaTGjYhQGLh83RzidjzBm
	 SlCh2fLw0KhFIpFZ2g0f+1KzmnsoZ9KIS/kTWsPcKpKpStRgSADWrRWGY/OrNp2li5KXg
	 oL8GWkARHjyc9aSisnqH9Tzhly2TIu25XNroH2DHEUI2UKYiJVEhRDNJO+RzSflHw2Et5
	 L/skdrAWYiHVvKtm0iXbPURypnsEkyk2Q+heJ+frUpyu3mjZqpNQjtPb+r2uvxTocAEZa
	 4gLQ2s45NN2OFzNUTE6oeR3AQY29nrktmRHBHiVuCH6WfhuoVpm9qHSKaYfrlBa/deg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=urtH6Ygpoje113X35QUx6zutW84n/+7OpA79oAGtfk0=;
	b=We6xrYdqgCW4iT/3Z9ipZpkhG2QrRY/aowpTfpQUUHt9d37N5J/ixZ9QsYT71hsvr0tZ
	 eoebsMl/VQnkjL/QL1cezMF2eP0M/6r6aP4xQKT8kV7dLxhOVCukl5EEtBD1dlafrdcLW
	 SdUEd/2UNcSxPpcthtR7lX3XqZqGkHnh5Q1wtgFZ3wtl2a7IfS/YVecybsle7+PKJQpvL
	 usYNmMHKiz4gtJf5wxwd2pt0lVo/yFNrjI/80a09tCbF3wpuNQkhVpYj2egf99aKP59aw
	 /Gyt1mwSZuTqjiQ4Evy5MfmRE/2yT+H6y2EduaUQoSqmkDPDScWSN3gzA6VLBusThUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/QragMv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F840606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/QragMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3A21F0092B;
	Fri, 11 Dec 2026 10:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986154;
	bh=urtH6Ygpoje113X35QUx6zutW84n/+7OpA79oAGtfk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/QragMvlQ127piLVbF+JCKbXXXSyMTxPkmJ6skHXaSZBGlPIRdqIm1DkooTwo5nr
	 V0M04G0DGhKz6Ml68CdK6rJhVXcVsaZfrJJtyZ1GEawnu4XrcLPM75PLEjz8v/nCNP
	 PFi2ti+KmjmiI2DqTlFpECOA1Sevha7y9Konkuo9kFI306EGsHKsTIq/KMX+DrwSPY
	 zKCgw+kJeDbv/oM2fsESEFcdObG1KRN8zg6T3X2YE/Ad0OnpLNZ75Q/v4IGHeM29HM
	 JQo0VCo1QrhHlaqsYRVK4U4LyZY/O3t80T3g844FYJ40IVqqdjXE37D72/uyGqbqpi
	 GR/Ubfu0jX7lg==
Message-ID: <sashiko-outbox-263155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: scx200: bound the margin to what the counter
 can hold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101659.1859966-1-zhugl3@xiaopeng.com>
References: <20261211101659.1859966-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:49:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: scx200_wdt: build note claims x86-64 test for
  X86_32-only driver
--

commit 9a1432df937866f9d0a6027037df1ae008112c1e
Author: Liu Chao <liuc63@xiaopeng.com>

watchdog: scx200: bound the margin to what the counter can hold

This commit adds an upper-bound check in scx200_wdt_ioctl() so
WDIOC_SETTIMEOUT rejects margin values whose scaled restart value would
overflow the 16-bit wdto_restart counter.

> Verified by compiling an x86-64 allmodconfig kernel with this
> change applied (zero warnings).

[Severity: Low]
Did the x86-64 allmodconfig build actually compile
drivers/watchdog/scx200_wdt.c?

In drivers/watchdog/Kconfig, SCx200_WDT depends on SCx200 && PCI with no
COMPILE_TEST fallback, and arch/x86/Kconfig restricts SCx200 to X86_32.
An x86-64 allmodconfig build skips scx200_wdt.c completely, so an
ARCH=3Di386 build is needed to compile-test the change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101659.1859=
966-1-zhugl3@xiaopeng.com?part=3D1
