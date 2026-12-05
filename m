Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495272;
	b=UG+aBCCSoXsoQnkh0pnrfUhMW+aEt+7xLyHtZfrKvffh2o7ikBBwuYoqgZi6s8qmgoKJ
	 stewqTatOL3oPeC5nS2aCPWWCJs7gxooYKG5kZPTscTDvL4UZlbNLetuzXGyT/Zakkl3Y
	 uxt5Wsmkl6VsP1r/H/CauBYx+S1jWej2ZUt8XrhxPWzR1+s/6QUB6KZTkbiEIOMDoY8gi
	 /5cAD+1Qfwbq7IB2drg1fDQHwxcMxXoZAlQ3OTiq/XiYBjDKvQNvpS+odwb4/7ptHSC3i
	 jOMw45xdxYrr1yJW+0yUDCs5Hgp1dDQ3YF+wc4P1tdZipxDNPO74wR+RNjvKWGLpDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495272;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=C11QAdQg9nYuY4lOaxbNJnei7y7AiJL+ldbgxcY9iTU=;
	b=2NBXFHqVuuqsJgzGJ4fjncsOn1VrG+Lbb8A57GAkLgcZDFotyURpKxEgw2u4uuD3DQcN
	 tQD3Qx1lKe+8UsY5PsITt3uB7mBOzmxoJthnSqNLI2E3/a6DEfiCn4iWPNBbO8vCYqOi/
	 8uyiVHPKtt+dqwHIGI2Ub0DfvneM6QuJzv8Nh5/X2KELRbeMw1Ja+IbAW+RHIDKOZmdz0
	 MCpE/cARZdW5fYmDGvGOuUOQ6sx3P7BJ/hSXZjSqFqWVOEQk74xx14os2lnY9TSEIPBQ3
	 gEkj4+foXfzwrc7+h2ckl7Yr1t/rPI2+Ij+z/LQubR7VZhkTld1haHX/n+AoG28yhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OmlEJu5C;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF909606A332
	for <linux-watchdog@vger.kernel.org>; Sat,  5 Dec 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF909606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OmlEJu5C
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id ZaNxxKdy7OOJnZuUAxovmv; Sat, 05 Dec 2026 18:27:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZuU9x6ayqxnYNZuUAxflRl; Sat, 05 Dec 2026 18:27:50 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1457a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=M-_yyBmQsdvbVogHnU8A:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=C11QAdQg9nYuY4lOaxbNJnei7y7AiJL+ldbgxcY9iTU=; b=OmlEJu5CgCHY
	lDtcQgSjg85cWLGJTYv+AWY8UcCRZcxVIw5fDpgHEEXCuQzKUxEahIMh5E3VMuSq8RY/2z8N6/9L6
	yfh2ffOGWJ7sVFwEjmPDn2J38p1j5y+LmdjXtjN2XoNr0zL+BbbqNV4uwmHJsPFubXbJr4zOrtuA7
	Bds0pYidEc0keQu2DxZGivQmjNVRjQW20/0v/YkFyZfz70R2sS018UTSJPRtOZChPbJbW9DMuOtuW
	ljN0E81iw1O5AuAMiSq7pz7EUt/v3LUomoiUDjxzuuXX+ZuryOSWoB5eG027AtW3UJXjiO5uoecu+
	IHwKmjm2yl4V/lttj4sqlw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45402)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZuU9-00000000rQ9-2Q9h;
	Sat, 05 Dec 2026 23:57:49 +0530
Message-ID: <6c3fb4e2-704b-429f-ac5c-e576fbb68006@roeck-us.net>
Date: Sat, 5 Dec 2026 10:27:48 -0800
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
Subject: Re: [PATCH 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <20261204174814.453359-3-pmenzel@molgen.mpg.de>
 <sashiko-outbox-250389@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 xsFNBE6H1WcBEACu6jIcw5kZ5dGeJ7E7B2uweQR/4FGxH10/H1O1+ApmcQ9i87XdZQiB9cpN
 RYHA7RCEK2dh6dDccykQk3bC90xXMPg+O3R+C/SkwcnUak1UZaeK/SwQbq/t0tkMzYDRxfJ7
 nyFiKxUehbNF3r9qlJgPqONwX5vJy4/GvDHdddSCxV41P/ejsZ8PykxyJs98UWhF54tGRWFl
 7i1xvaDB9lN5WTLRKSO7wICuLiSz5WZHXMkyF4d+/O5ll7yz/o/JxK5vO/sduYDIlFTvBZDh
 gzaEtNf5tQjsjG4io8E0Yq0ViobLkS2RTNZT8ICq/Jmvl0SpbHRvYwa2DhNsK0YjHFQBB0FX
 IdhdUEzNefcNcYvqigJpdICoP2e4yJSyflHFO4dr0OrdnGLe1Zi/8Xo/2+M1dSSEt196rXaC
 kwu2KgIgmkRBb3cp2vIBBIIowU8W3qC1+w+RdMUrZxKGWJ3juwcgveJlzMpMZNyM1jobSXZ0
 VHGMNJ3MwXlrEFPXaYJgibcg6brM6wGfX/LBvc/haWw4yO24lT5eitm4UBdIy9pKkKmHHh7s
 jfZJkB5fWKVdoCv/omy6UyH6ykLOPFugl+hVL2Prf8xrXuZe1CMS7ID9Lc8FaL1ROIN/W8Vk
 BIsJMaWOhks//7d92Uf3EArDlDShwR2+D+AMon8NULuLBHiEUQARAQABzTJHdWVudGVyIFJv
 ZWNrIChMaW51eCBhY2NvdW50KSA8bGludXhAcm9lY2stdXMubmV0PsLBgQQTAQIAKwIbAwYL
 CQgHAwIGFQgCCQoLBBYCAwECHgECF4ACGQEFAmgrMyQFCSbODQkACgkQyx8mb86fmYGcWRAA
 oRwrk7V8fULqnGGpBIjp7pvR187Yzx+lhMGUHuM5H56TFEqeVwCMLWB2x1YRolYbY4MEFlQg
 VUFcfeW0OknSr1s6wtrtQm0gdkolM8OcCL9ptTHOg1mmXa4YpW8QJiL0AVtbpE9BroeWGl9v
 2TGILPm9mVp+GmMQgkNeCS7Jonq5f5pDUGumAMguWzMFEg+Imt9wr2YA7aGen7KPSqJeQPpj
 onPKhu7O/KJKkuC50ylxizHzmGx+IUSmOZxN950pZUFvVZH9CwhAAl+NYUtcF5ry/uSYG2U7
 DCvpzqOryJRemKN63qt1bjF6cltsXwxjKOw6CvdjJYA3n6xCWLuJ6yk6CAy1Ukh545NhgBAs
 rGGVkl6TUBi0ixL3EF3RWLa9IMDcHN32r7OBhw6vbul8HqyTFZWY2ksTvlTl+qG3zV6AJuzT
 WdXmbcKN+TdhO5XlxVlbZoCm7ViBj1+PvIFQZCnLAhqSd/DJlhaq8fFXx1dCUPgQDcD+wo65
 qulV/NijfU8bzFfEPgYP/3LP+BSAyFs33y/mdP8kbMxSCjnLEhimQMrSSo/To1Gxp5C97fw5
 3m1CaMILGKCmfI1B8iA8zd8ib7t1Rg0qCwcAnvsM36SkrID32GfFbv873bNskJCHAISK3Xkz
 qo7IYZmjk/IJGbsiGzxUhvicwkgKE9r7a1rOwU0ETofVZwEQALlLbQeBDTDbwQYrj0gbx3bq
 7kpKABxN2MqeuqGr02DpS9883d/t7ontxasXoEz2GTioevvRmllJlPQERVxM8gQoNg22twF7
 pB/zsrIjxkE9heE4wYfN1AyzT+AxgYN6f8hVQ7Nrc9XgZZe+8IkuW/Nf64KzNJXnSH4u6nJM
 J2+Dt274YoFcXR1nG76Q259mKwzbCukKbd6piL+VsT/qBrLhZe9Ivbjq5WMdkQKnP7gYKCAi
 pNVJC4enWfivZsYupMd9qn7Uv/oCZDYoBTdMSBUblaLMwlcjnPpOYK5rfHvC4opxl+P/Vzyz
 6WC2TLkPtKvYvXmdsI6rnEI4Uucg0Au/Ulg7aqqKhzGPIbVaL+U0Wk82nz6hz+WP2ggTrY1w
 ZlPlRt8WM9w6WfLf2j+PuGklj37m+KvaOEfLsF1v464dSpy1tQVHhhp8LFTxh/6RWkRIR2uF
 I4v3Xu/k5D0LhaZHpQ4C+xKsQxpTGuYh2tnRaRL14YMW1dlI3HfeB2gj7Yc8XdHh9vkpPyuT
 nY/ZsFbnvBtiw7GchKKri2gDhRb2QNNDyBnQn5mRFw7CyuFclAksOdV/sdpQnYlYcRQWOUGY
 HhQ5eqTRZjm9z+qQe/T0HQpmiPTqQcIaG/edgKVTUjITfA7AJMKLQHgp04Vylb+G6jocnQQX
 JqvvP09whbqrABEBAAHCwWUEGAECAA8CGwwFAmgrMyQFCSbODQkACgkQyx8mb86fmYHlgg/9
 H5JeDmB4jsreE9Bn621wZk7NMzxy9STxiVKSh8Mq4pb+IDu1RU2iLyetCY1TiJlcxnE362kj
 njrfAdqyPteHM+LU59NtEbGwrfcXdQoh4XdMuPA5ADetPLma3YiRa3VsVkLwpnR7ilgwQw6u
 dycEaOxQ7LUXCs0JaGVVP25Z2hMkHBwx6BlW6EZLNgzGI2rswSZ7SKcsBd1IRHVf0miwIFYy
 j/UEfAFNW+tbtKPNn3xZTLs3quQN7GdYLh+J0XxITpBZaFOpwEKV+VS36pSLnNl0T5wm0E/y
 scPJ0OVY7ly5Vm1nnoH4licaU5Y1nSkFR/j2douI5P7Cj687WuNMC6CcFd6j72kRfxklOqXw
 zvy+2NEcXyziiLXp84130yxAKXfluax9sZhhrhKT6VrD45S6N3HxJpXQ/RY/EX35neH2/F7B
 RgSloce2+zWfpELyS1qRkCUTt1tlGV2p+y2BPfXzrHn2vxvbhEn1QpQ6t+85FKN8YEhJEygJ
 F0WaMvQMNrk9UAUziVcUkLU52NS9SXqpVg8vgrO0JKx97IXFPcNh0DWsSj/0Y8HO/RDkGXYn
 FDMj7fZSPKyPQPmEHg+W/KzxSSfdgWIHF2QaQ0b2q1wOSec4Rti52ohmNSY+KNIW/zODhugJ
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-250389@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZuU9-00000000rQ9-2Q9h
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:45402
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 20
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDp2GJxzp6PzWb0+kxmjpuabCJOrmzsVxIeFfVQpIMG7y3zx9sFmYCEkfrFjNo+Ygy3nYJXCir3gTw1bEIRYHLQp2+SyGPOf6WAXZlCkpKXjnfpXruX0
 tD9Ru+yiyDsxY6lxbYcWtA0TkafBwoYaBewJSHY/OGl7GmYe7+4JERjPYl2XF9ypU1UhFziU45FKhBkUQI2PCeE0rh8Iu3+cbLNAYlzbTHuV4B2+2+wh6y1r

Paul,

On 12/4/26 10:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] watchdog: s3c2410_wdt: Exynos7885 lacks cluster-index for
>    dual-cluster WDT
> --
> 
> commit 7a5a0506c679738f236f832bf5f15a5fb7bbbdcb
> Author: Paul Menzel <pmenzel@molgen.mpg.de>
> 
> watchdog: s3c2410_wdt: Add Exynos7885 support
> 
> This commit adds Exynos7885 variant data and the samsung,exynos7885-wdt
> compatible entry to the s3c2410 watchdog driver, using the Exynos5 PMU
> register offsets with bit 24.
> 
>> diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
>> index ab04ae9374d25..67d4e55093b9b 100644
>> --- a/drivers/watchdog/s3c2410_wdt.c
>> +++ b/drivers/watchdog/s3c2410_wdt.c
>> @@ -259,6 +259,16 @@ static const struct s3c2410_wdt_variant drv_data_exynos7 = {
>>   		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
>>   };
>>   
>> +static const struct s3c2410_wdt_variant drv_data_exynos7885 = {
>> +	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
>> +	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
>> +	.mask_bit = 24,
>> +	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
>> +	.rst_stat_bit = 24,
>> +	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
>> +		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
>> +};
>> +
>>   static const struct s3c2410_wdt_variant drv_data_exynos850_cl0 = {
>>   	.mask_reset_reg = EXYNOS850_CLUSTER0_NONCPU_INT_EN,
>>   	.mask_bit = 2,
> 
> [Severity: Medium]
> Should Exynos7885 use per-cluster variant data selected via
> samsung,cluster-index in s3c2410_get_wdt_drv_data() instead of a single
> variant hardcoded to bit 24?
> 
> In-tree Exynos7885 code shows a dual-cluster SoC with two watchdog clock
> gates: exynos7885.dtsi defines both cluster0 and cluster1, and
> clk-exynos7885.c defines CLK_GOUT_WDT0_PCLK and CLK_GOUT_WDT1_PCLK.  Other
> dual-cluster Exynos SoCs in s3c2410_wdt.c select variants by cluster index.
> 
> Together with commit "dt-bindings: watchdog: samsung-wdt: Add Exynos7885
> compatible" forbidding samsung,cluster-index, hardcoding a single PMU bit
> locks in a single-instance DT ABI.  Supporting the second cluster watchdog
> later would then break backwards compatibility or need a new compatible.
> 
> Unless the cluster 0 watchdog is absent or unusable in hardware and
> documented as such, supporting samsung,cluster-index here would avoid locking
> in an incompatible binding.
> 

While I agree with Sashiko's concern, I don't think this is my call to make.
I plan to apply this patch if the bindings patch is approved by a DT maintainer
unless I hear otherwise from you.

Thanks,
Guenter

