Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494093;
	b=S1J9FDF0cVUGNhzPB7vk79rt6TBIkqVYovz7NZ8VcgmU4j2hdCAosost2Yq7Tcln3tJq
	 ND1Ofuxcr3F7R7XGIjNTncOytmu1GyeAb3B4oMA7ffmRToC5tIFMjAC+JvcbvIWyyxUNK
	 UXRVf/zyG/MrcpkyESvP5XqQzmvECE1P3IE+nbUySFtjIf1vWmJn95bOWHCK7AQp+fmND
	 VqTpruZlGourW0qxhCuSm0Ys9X9gNfGBQldLCjsjM6cTMPFM0XcVyIido4SaQGmJqLHix
	 rVun+WOw7ESaGEN+5pB+9WBdZNMHhX///XOAjQyIWJYuempj0AIe+etK5yKSaaZAdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494093;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=R/XUX7q5TJR1NsJo7RAE0PAPOtqvUM5C8YE/e8uEoNI=;
	b=GdNyHBJBiIKg5CVFIDEoSI6SOgtlHL2veFma1aZE91k+tcWabTuNd+CRrNkLsLb+Zv4J
	 vhBxDaT3l7PKO3U2A2lZ/yqQuikgTo2/a4PJN8xJwFpnDgMiTMvRiTvMCd4NWPiUKurDY
	 Ol5Q2OlwT21w/B2fjIZg6DKdMJ5lyRcqXb5RSCdRvemW1WGJWNgpfQs8oS5SIunTZdc1e
	 PC+LpIMPSJeU6295LLIcIjkBDBcYL/stlO8FWnyHPhQZ/VfZ9PzdBI+7ACF1QKmuRRtl6
	 oWRXfrn6NNPctlEUzPEftCwcqNDxvHWzgbuROWAnyhoWv9cMvAlH9ei+aUTDTFxCTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZBP8yWst;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36572606A31F
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 18:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36572606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZBP8yWst
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ZjkcxuJTJRiNxZuBAx5xGJ; Sat, 05 Dec 2026 18:08:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZuBAxNAbLZHbuZuBAxl6pG; Sat, 05 Dec 2026 18:08:12 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b14530c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=hzGXtpNrAAAA:20 a=UtKbHMNHlESTDrwYSLIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22 a=bA3UWDv6hWIuX7UZL3qL:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=R/XUX7q5TJR1NsJo7RAE0PAPOtqvUM5C8YE/e8uEoNI=; b=ZBP8yWstGPcG
	UPBpSIDbRgXXSFL3v4lBu1ttM5sUZHh7fhbAOfO2CWflnoBAbfT8poEs9RLIqFKt8B5YyxmXXHLUx
	VsEZcPhIisv1BK+yysGaWlnQhr1KeJoDt3CeeEW+IiQ0w+v+suFfh0bzEUqkX3/C4OkfHWmxG62Xz
	AzEbeMZXNVLC5W4j4lPV+9jaZ52XCx/Q7UkBXJx5uuV/8HOz96cgxZ1pwXWYekUjI99F9n5shp5Xp
	qg/nPc65ZgHRff8jNBXs6C4tlpvKVKgrGxUBdItjgwfxygrO6oblGclQe/gzHePUK+vTSvFDk31Fe
	mKFYJ91uIySBTwsMByfNwQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46850)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZuB9-00000000jBa-34YV;
	Sat, 05 Dec 2026 23:38:11 +0530
Message-ID: <9255c16e-0f61-49d6-97c2-a2cc5a3bb59d@roeck-us.net>
Date: Sat, 5 Dec 2026 10:08:10 -0800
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
Subject: Re: [PATCH 0/3] Add the Exynos7885 watchdog
To: David Virag <virag.david003@gmail.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Umer Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZuB9-00000000jBa-34YV
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:46850
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPHk3EILO8QcvSgB3+wNRY+SqGRSMIWZ4OB5V8JfjvFp2TEEpZcQvIKtMFf7Jvb0HvEhDatRTJjc7/9c/JTCYs6HaRtBGCv+IpSDYtRhTDxoMjpSOMaU
 ylEPqlzJXkKMCeyZwONrggRRMnaelzFChNKiv/q1T0sxpkwF7rxEV5xFO80A7i4kFkl01Sfs63ZsCI9XmEKCvTUfZ6M6hnmXDzQy+Kf2OGqPA95/ovbxXiZ/

Hi,

On 12/5/26 08:44, David Virag wrote:
> On Fri, 2026-12-04 at 18:48 +0100, Paul Menzel wrote:
>> The Exynos7885 has the usual Samsung watchdog at 0x10060000,
>> controlled
>> through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
>> MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant
>> and
>> the SoC node (disabled).
>>
>> The values come from Samsung’s kernel source for the SM-T510 (Linux
>> 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which the
>> SoC uses, with mask and reset status bit 24 [2], and the watchdog
>> node
>> of the SoC device tree [3].
>>
>> Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung
>> SoC
>> tree.
>>
>> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with a
>> board device tree that enables the node (not upstream yet – it is
>> meant
>> to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer
>> runs
>> and is petted through /dev/watchdog, an unexpected close resets the
>> SoC
>> after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset
>> in
>> the next boot. dt_binding_check, and dtbs_check of the Exynos7885
>> boards with the node enabled, report nothing.
>>
>> I found no other work on this watchdog on the lists.
>>
>> Claude Code (claude-opus-5-5) helped with this series: it looked up
>> the
>> values in Samsung’s kernel source and device tree for the SM-T510,
>> wrote the changes and commit messages, ran the checks, and ran the
>> tests
>> on the tablet. Each patch carries a note saying so.
>>
>> [1]:
>> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
>> [2]:
>> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
>> [3]:
>> https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984
>>
>> Paul Menzel (3):
>>    dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
>>    watchdog: s3c2410_wdt: Add Exynos7885 support
>>    arm64: dts: exynos: exynos7885: Add the watchdog
>>
>>   .../devicetree/bindings/watchdog/samsung-wdt.yaml    |  4 +++-
>>   arch/arm64/boot/dts/exynos/exynos7885.dtsi           | 11
>> +++++++++++
>>   drivers/watchdog/s3c2410_wdt.c                       | 12
>> ++++++++++++
>>   3 files changed, 26 insertions(+), 1 deletion(-)
>>
>>
>> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
> 
> For the whole set:
> 
> Exynos7885 has two watchdogs. The other one is present at 0x10050000
> like on the Exynos850. The IRQ I haven't tested but I suspect it to be
> 232. As for the PMU registers, I currently have no information.
> 
> This is the reason I haven't submitted WDT patches so far, as the other
> WDT is kind of undocumented currently.
> 
> If information on this gets discovered, then at least the DT bindings
> will probably be wrong, as samsung,cluster-index will be needed.
> 
Sorry, I don't immediately see the point you are trying to make.
Does the existence of another watchdog in the hardware in any way
prevent, impact, or even influence adding support for _this_ watchdog ?

Thanks,
Guenter

