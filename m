Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406582;
	b=kbuN7ZsaBiY+pa6opvk3QIUAOtlgWANagJA6QemtZ+cv8mKj6JH7IsiKm3PWk0sYXFpp
	 Qh35pWJItSTrbbyLwI5lhAL5PyFbeibUD7lwWAejMDOao2YLZfqr5peQMjtI4ciQ5zdmz
	 2fmpd7/0b97JJZcyI2VRbFImRTNLkv13C2ZIzgxaUok435JICehvVDks4/bufgMkHfJRE
	 BEqfatUnsj82SzqeeQOhVtPpaIG0bdG+Yxgd56wed9td/WFXZYYmJEN8Ytuj4e0JKGWZV
	 D+gfNMxd8+ZGHXxXNJjp+gKxF8hsVLCK/JSMcic817ua1YWp67gI3m1wiZ0SvJZGM5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406582;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=r5pJ2BigiqOShVhY6HOAEYM57kROAzG+U64w5/jR+yw=;
	b=b8EO0APVvc1UjpEfdWOThd6AwG+52/DvfxxWPd1/yG/IKN/G+DO491PLcn+ui2Q1IUwh
	 vw5WGdpe/+9o228Iv3/4A6OjRttKQAJIMTGzjYN1TbqSxpGcfr9s3kd5PivjvULehJKe4
	 SlmQh4tVr9Ed6N0HpcBRB0U9M/KjtlyeZ7hxaO3yX+5Yl5HWqvnqRSayuFbjIsW1MQtqH
	 jzB5PWg/QOeXfn1KNl5/JXuVlhZCqnP3LgG/pwj4xefandW/17mjI+cwAQe56udy6M6xi
	 IyKUgv5B/KHmBl3lnjfFRiZBaQnO9r0BXygWe0VqagDulrzHW3upmwGDfH0pG6uluLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=LhkjJtrO;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1476A606A32D;
	Fri,  4 Dec 2026 17:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1476A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=LhkjJtrO
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id C5F154C442F933;
	Fri, 04 Dec 2026 18:48:20 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 0/3] Add the Exynos7885 watchdog
Date: Fri,  4 Dec 2026 18:48:09 +0100
Message-ID: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406501; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=r5pJ2BigiqOShVhY6HOAEYM57kROAzG+U64w5/jR+yw=; 
	b=LhkjJtrO9rObgYQteyORikTqE+ykMraoANKkVPLGP7qoJ1MLCg9Rpp/9bnTrfuA8AmKT7AaSjpaK
	j8raZ83KutlYUdkPpE6BflkNtdBdWLQ5IT8k0VaRuoGCeNDmSuQQETgg11qdc+6FceefMLIQy6iWxt
	zgFSAder+dxfpbQEPqnVbfxoKettOhegw+4Swewky1if1lR17HenNPHAOFmLV2lf2Ru2lsYx1mDhrB
	hCEwNph01/jcf+0oNL+5zSGPd2jr1EHyDcZbRDG39FPaNQSgcnBEFdhlSK1lDQTnGhCdnp/9L5JAT9
	GkA+U2cxn0WGdowRCy6jcG/g5xz4y8RQ==

The Exynos7885 has the usual Samsung watchdog at 0x10060000, controlled
through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant and
the SoC node (disabled).

The values come from Samsung’s kernel source for the SM-T510 (Linux
4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which the
SoC uses, with mask and reset status bit 24 [2], and the watchdog node
of the SoC device tree [3].

Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung SoC
tree.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with a
board device tree that enables the node (not upstream yet – it is meant
to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer runs
and is petted through /dev/watchdog, an unexpected close resets the SoC
after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset in
the next boot. dt_binding_check, and dtbs_check of the Exynos7885
boards with the node enabled, report nothing.

I found no other work on this watchdog on the lists.

Claude Code (claude-opus-5-5) helped with this series: it looked up the
values in Samsung’s kernel source and device tree for the SM-T510,
wrote the changes and commit messages, ran the checks, and ran the tests
on the tablet. Each patch carries a note saying so.

[1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
[2]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
[3]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984

Paul Menzel (3):
  dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
  watchdog: s3c2410_wdt: Add Exynos7885 support
  arm64: dts: exynos: exynos7885: Add the watchdog

 .../devicetree/bindings/watchdog/samsung-wdt.yaml    |  4 +++-
 arch/arm64/boot/dts/exynos/exynos7885.dtsi           | 11 +++++++++++
 drivers/watchdog/s3c2410_wdt.c                       | 12 ++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.54.0

