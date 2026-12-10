Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903580;
	b=KNdSfaPuOgTKDvnxs+XtHi54PzvzT5uJJ9m4E1naRl2zEfbXiyxlKhJmh35orlwmODce
	 pKFHce9XwOnC7Eerlyls7A/QyaPOIKJINKf83zkjC+6oUTnaFWsDIdNL9/ZtWl5S/uULJ
	 xeBXDcfI0f5oooRXcqPKVOeVAiU1hdwgCkYdG6y8zJshCDCfFla1zrF/23aIsausRETQq
	 sHzPOeyK2qfnYEdCoE3fB363xCucXtnL2lpbCol9q+j46hMKzvmMJ+rlTLSu3HNk7O757
	 v6iwWnw5k7b3jdAh/hs23AzNEQ86X4H6ygQuoBDdmIVOKqkoVDSLHoS4CkMBeEZKOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=qu5HYP9e2neEOoMW3Qgc1Scv+NW3y8dXnW37medkZBw=;
	b=0lcaUjMapjFaf1NggXnm2gea3WpqJLL5sk679BTvVVw4OjhGuXDzrpy7nOID9uAi0M8/
	 J1Y9VqNZsKBiO32gabS3gVtsdKUzhtABYUyBO8RBteMIzcE685ouRWs6dyEp1WleSdiOB
	 ctspJ9bgWzi46hsT+n9VjiYVNP7SeHGZtlA8UmKZ5JJY1mdFwXPnrmgVYkckSpIV+1MNi
	 g1zQGlQcgo4UOMIPqSr8z7GgifakMYaoViTz34yTypyFc2gyn3IRwAFe52SPI5HYAu5/R
	 3VVDP+t4RBayWPFYHwOhixmF38aWaFxguvlE1xm1kFFGewj20yoKQoxM5TN5Iu27uwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=G20md3MR;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B790606A31A;
	Thu, 10 Dec 2026 11:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B790606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=G20md3MR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=qu5HYP9e2neEOoMW3Qgc1Scv+NW3y8dXnW37medkZBw=; b=G20md3MRayGQawaZjsejYfMRH3
	f9qaPB8TlS9T7rdFOkg776f48cDWr4FWOVGHRJQYCogv2QBy4kNbvAmYyMkGFPxddsvruKzy/cvAf
	yeW1G9+7hi4Koq3g7PMK+0LNDvSB7a+z32eApintFIOW4F/7ykn44gxYcKWNNvZi0a3Mz3h3P3F0s
	L8IL5FUz+KG37dgPBaHYj99QFMWzGebMM+OKMlMxIldNaRzTJS/04xd4TyE6KUOiprCX4ZKVWTFWU
	D/qx4SZKDD6wfz/XDY9cKVtPfU34483CjC2zKi6q7NSXOP9+/veb4Li4blFoSlvJMbclKteZAcHe5
	8+bAwvyQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbchf-000Vkc-0m;
	Thu, 10 Dec 2026 11:52:52 +0000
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
Subject: [PATCH v2 0/2] watchdog: mstar: msc313e: add the M7642
Date: Thu, 10 Dec 2026 19:52:34 +0800
Message-ID: <20261210115236.7-1-emfox@debian.org>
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

v1 added a second driver for the M7642 watchdog.  Daniel pointed out that
it is the same block the MSC313e already uses, so v2 adds a compatible to
that driver instead.  The second patch has the register comparison and the
three things the M7642 needs on top of the existing driver.

Tested on the FFALCON 65S535D Pro (M7642, arm64) with 7.4-rc6: the driver
probes, wdctl reports a 30 second timeout, and opening /dev/watchdog
without feeding it reset the board about 30 seconds later.

Signed-off-by: Emfox Zhou <emfox@debian.org>

---
 .../bindings/watchdog/mstar,msc313e-wdt.yaml | 1 +
 drivers/watchdog/Kconfig                     | 1 +
 drivers/watchdog/msc313e_wdt.c               | 9 +++++++++
 3 files changed, 11 insertions(+)

Emfox Zhou (2):
  dt-bindings: watchdog: mstar,msc313e-wdt: add the M7642
  watchdog: msc313e: add support for the M7642

Changes in v2:
 - rewritten as M7642 support in msc313e_wdt.c instead of a second driver
 - the Kconfig dependency, nowayout and the identity strings as in the patch

Link: https://lore.kernel.org/all/20261210085155.7-1-emfox@debian.org/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
