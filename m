Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283549;
	b=S5msCaSHFxWr+lAFXhgss+jYpyG1PIXVtVmN3sN50lbV/xIHd+eSiWilNSkvm/eOyeLe
	 4DgDXDMJIvmbrxOGkz5npDtlRORoa50w9uC/vuLDsdEqT+AfWi3rb5eoCLSIiHqZ7AUPa
	 yZING37N37wzeswOO+/ysWvcBrR4QFg37K/rPvCDZSUC5+XeaTpRobvXoj2aSQ17dEboA
	 x73Rr8q0bZCcMpe2g5PeGTjJpweNRNCnlNPewm70lBPxwPSispqot/sy4UbLCxUIkwgEm
	 0KfB4qtzHF5ECauXNUxxvjqbT4qXr3x3fsmb2HndepJDyofpb5tYdjlq4FhuKD8VXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283549;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=lAJThozmnYW4gm93yLl1nXhsrNkNNqLRjb0T2RM+7rc=;
	b=vAHljPtNw39zr1ogNloicHyQbA6tNtKtsytgN1SaBaCGADDxf+NPjfEUOj/gA4CLj42J
	 oSRYD0OUGpK2h2iKMSTlOfKArf9N/F60tcSMnSUfLb0llSKYH9pCvlKJnYBiu9vDRCit1
	 +V18SSh3rkypO6mDksOjTsffNxkbtkkq7Jp7Udv+LtJwBykkga7IkNQFbONFETbBCjwVv
	 3uVIB3Q4sOt96x+RtojtDzIFs5qkvycIvd+kPqYKg7+kdAej56Kl7faSyByo3ju3Wi4Ka
	 ZLT+0c6ViA7yD3yWDmkWQO87ceFAgaWr/VAHklvnXCRxtnzVwjs0juWMfb5DSS8js7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nk+tGxcE;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FCF606A31D;
	Mon, 14 Dec 2026 21:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nk+tGxcE
Received: from [192.168.0.21] (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 2E1104C5E4F563;
	Mon, 14 Dec 2026 22:25:10 +0100 (CET)
Message-ID: <7715bbf8-dae9-4d46-a071-8ededde0f711@molgen.mpg.de>
Date: Mon, 14 Dec 2026 22:25:03 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Add the Exynos7885 watchdogs
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 David Virag <virag.david003@gmail.com>,
 Umer Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797283510; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=lAJThozmnYW4gm93yLl1nXhsrNkNNqLRjb0T2RM+7rc=; 
	b=nk+tGxcEDUdLvsNtjE0BwHs1Gm/aaLMWTK+enyg0WtVSuF+uiYMd/yem8HCvHpOeYeurXVV1DzNZ
	62zAfQXul1pDdsN/gKNfA+b/SaT7Kmv2rECPE0ypaudLMPNcaf6xD+Xzexfx40FL9go5z7KGgakiUx
	y/F6jt1vrBaI/QkpSLStnsyxpGH+PuxnZtFBlMMdBDCpdIkF/4gA7d5QLTU9z2lnU8oZ04eWVvVWOe
	FgIFdL/qAeAIosXYeEvcJvZ/g3WRjdQ7ZV5zCv52ZG/0uRVByTxe7KMte7MVsuA5LUN2gc3pAM6o6B
	ipTYTvfhSrLyRLWT5LRWhb5nh4FE4Wag==

Dear Linux folks,


Am 14.12.26 um 22:11 schrieb Paul Menzel:

[…]

> Changes in v2:
> - Describe and support both watchdogs, selected with
>    samsung,cluster-index, instead of the cluster 1 one only. Sashiko’s
>    review of v1 asked for this [5]; the cluster 0 values are measured on
>    the SM-T510.

I sent an outdated copy and missed crediting David here. He asked for 
samsung,cluster-index too [6], and he found the same cluster 0 values 
(SPI 232, PMU bit 23) independently on the Galaxy A8 (2018, jackpotlte) 
[7]. The “(Sashiko)” in the changelogs of the three patches should read 
“(Sashiko, David Virag)”. Thank you, David.

David, if you can test v2 on jackpotlte, a Tested-by would be appreciated.


Kind regards,

Paul


> - Patch 3: “Add the watchdogs” instead of “Add the watchdog”.
> 
> v1: https://lore.kernel.org/all/20261204174814.453359-1-pmenzel@molgen.mpg.de/
> 
> Claude Code (claude-opus-5-5) helped with this series: it looked up the
> values in Samsung’s kernel source and device tree for the SM-T510,
> wrote and ran the probe of the cluster 0 watchdog, wrote the changes
> and commit messages, ran the checks, and ran the tests on the tablet.
> Each patch carries a note saying so.
> 
> [1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
> [2]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
> [3]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984
> [4]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/include/dt-bindings/clock/exynos7885.h#L55-L56
> [5]: https://sashiko.dev/#/patchset/20261204174814.453359-1-pmenzel@molgen.mpg.de
> 
> Paul Menzel (3):
>    dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
>    watchdog: s3c2410_wdt: Add Exynos7885 support
>    arm64: dts: exynos: exynos7885: Add the watchdogs
> 
>   .../bindings/watchdog/samsung-wdt.yaml        |  8 +++--
>   arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 24 +++++++++++++++
>   drivers/watchdog/s3c2410_wdt.c                | 29 +++++++++++++++++--
>   3 files changed, 56 insertions(+), 5 deletions(-)
> 
> 
> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328

