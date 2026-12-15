Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294907;
	b=S882s3bHk5/4uxsz2p7hkVKeuldofm6GqjazXZXh87Y7ticij3SoHVZq8OArtn5ba9z+
	 vcPhZbcHNUQZ9dqTrX11uBdb2xPsxZS9IecEcT0HU5+MFIWV5kdpFQQgnUd0V170dtLTX
	 6T6IqU2BexUomE+N8k/FkmSPZ0COMTxEKmSdmQii7LPWXRCBf2++Cv1NS0JzkPCZFmu8e
	 vosxUWf91lnZrhb0aG4xWx0z8LxZzZ2c0zgIr22LZG9ezqKuMWhTwtRJimxeZqfYUboJA
	 B9Q+KfSoVcy0d7qRHlnif6sePE1jJVy0xqrIoCe/SnY1ZdzPDAw64p96r5mOsNezvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294907;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=fV2WxYsfbBI9IWy0RG7co0vnZ6kMWJBDRUGiY3J0XHU=;
	b=xWrmJemeNzUNf5awFaab7UHV7LMm8AZiwnufdZXdV0i0Yk0ntkVhtHvIZoagugwCbRQR
	 B89CBo2nxP7mOPH/2f52LHbV3e/clnqq2NxvPIk+Z3wJNx4Je5zvwu9STkfMxrgAr1UAH
	 N1t2VDk3oOtA2LMISaCgt6DxaWOSAlAFc/A4lzv9b4nXHA4+F7Y+oAgZZToznQpAyVD+V
	 xkaG8JHBKZRS+jYEtkqk0naXr0LNoD/SOPDQhokkqWj3Rz6v1YU3fRGkVjeArfUfFWSV5
	 CNVNHfXiGtD0TPJo07ZboEQ9sLj5tZGHN93jZjAhOBGg1PvXcv2+0FfV5smwbMFMQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsCK4bU6;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A098606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 00:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A098606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsCK4bU6
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id dBqIxn83hV16IdGVWxjKnp; Tue, 15 Dec 2026 00:35:06 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dGVVxRAAIkya2dGVVxGHop; Tue, 15 Dec 2026 00:35:05 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b208b39
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=mth1fMoncvclo8bLa-MA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=fV2WxYsfbBI9IWy0RG7co0vnZ6kMWJBDRUGiY3J0XHU=; b=XsCK4bU67qAO
	yZ47IbxYjaWaQag7aSwDmbTu/+IBFOiBxh72raeuWwtxDuoKt4meNuwk7x52itnLJctVDOwubzouL
	+MCQW3j22TVzv3AOV0SlJ2ZmFPejzEH88+YkDPcksWjjjjTzz2ft4HTuC5NL0b2AiHMIGbzAl+RU0
	CT3c9OswSkePch95AqizXYOym5JsYP4VNB68Eip37KKWRCSJjR1jq+3gb3Eb0YajcWyeVJXy+F0Ko
	WpQgLGuH6EK8tRncqh74aQal8D9I13b6WDX4DbcbpHj1j7tplWB02beQIEK3FGkjNGH9DMCwBxkhv
	XXBMMk0dEPk5rO55MxCXJA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47348)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdGVV-00000001hpm-0ito;
	Tue, 15 Dec 2026 06:05:05 +0530
Message-ID: <a4f53184-0270-462b-b6e5-b1ad610caa5f@roeck-us.net>
Date: Mon, 14 Dec 2026 16:35:03 -0800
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
Subject: Re: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
To: Imre Kaloz <kaloz@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
References: <20261214093753.18153-1-kaloz@kernel.org>
 <sashiko-outbox-268241@kernel.org>
 <6c24344b-d739-40c0-88fa-771c453c47d9@app.fastmail.com>
 <2ba7685c-e084-40e7-be45-18653fec1b78@roeck-us.net>
 <a58dba6f-5452-4d4d-b156-a28a33e53ff8@app.fastmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <a58dba6f-5452-4d4d-b156-a28a33e53ff8@app.fastmail.com>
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
X-Exim-ID: 1xdGVV-00000001hpm-0ito
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:47348
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGmPRSIQ2t/sqka3/i+Wz9hY+k8Hdgv0NO3tfsOGqGzA+ErN2/nTeMhvWbNrns5kx/Eu2B+ZBm/Alndh7Bty0NPIgTqUg+9g9ez077rDJQYE0XJ2hN5N
 my7/jHKQmOWgW/sTgq4zQHav9eVwnEf59R7lk8pfkqnHTfgHay8OF1F3t/GyEqVrxe3iUctCz/n1VfFX4jPrhndvwkbhElPugL6imZuOIT0gzcQPPrw/lGUZ

On 12/14/26 12:52, Imre Kaloz wrote:
> Hi Guenter,
> 
> On Mon, Dec 14, 2026, at 18:55, Guenter Roeck wrote:
>> On Mon, Dec 14, 2026 at 11:05:34AM +0100, Imre Kaloz wrote:
>>> On Mon, Dec 14, 2026, at 10:56, sashiko-bot@kernel.org wrote:
>>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>>> issue to consider:
>>>> - [High] watchdog: octeon-wdt: wrong 0x80 divisor for CN30XX in
>>>>    octeon_wdt_init()
>>>> --
>>>>
>>>> commit 09bd9c5734a2fe492feb33e689344f6fd0d2edf3
>>>> Author: Imre Kaloz <kaloz@kernel.org>
>>>>
>>>> watchdog: octeon-wdt: fix the period on CN30XX
>>>>
>>>> This commit sets the watchdog clock divisor to 0x80 for OCTEON CN30XX
>>>> models in octeon_wdt_init().
>>>>
>>>>> diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
>>>>> index d29a638998475..930c4a2180933 100644
>>>>> --- a/drivers/watchdog/octeon-wdt-main.c
>>>>> +++ b/drivers/watchdog/octeon-wdt-main.c
>>>>> @@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
>>>>>   		divisor = 0x200;
>>>>>   	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
>>>>>   		divisor = 0x400;
>>>>> +	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
>>>>> +		divisor = 0x80;
>>>>>   	else
>>>>>   		divisor = 0x100;
>>>>
>>>> [Severity: High]
>>>> Is 0x80 the right watchdog divisor for CN30XX?
>>>>
>>>> CN30XX uses the standard CIU1 watchdog block (CVMX_CIU_WDOGX()) driven by
>>>> the unscaled core clock from prom_init(), where the 24-bit counter
>>>> decrements every 256 (0x100) cycles like other CIU1 models.  Only CIU2
>>>> (CN68XX) and CIU3 (CN78XX) changed the prescaler to 0x200 and 0x400.
>>>>
>>>> Halving divisor to 0x80 doubles timeout_cnt in octeon_wdt_init() and
>>>> octeon_wdt_calc_parameters(), so the watchdog fires at twice the
>>>> configured timeout (e.g., 120 seconds instead of 60).  On 500 MHz CN30XX
>>>> parts it also reduces max_timeout_sec from 5 to 4, giving an 8s period.
>>>
>>> The divisor is right for CN30XX. On a CN3010 (Netgear WNDAP330, 300 MHz)
>>> the CIU_WDOG CNT field, read back while it runs, drops by about 2343750 per
>>> second, which is one decrement every 128 clocks, not 256. With the old 0x100
>>> divisor the watchdog interrupt fires every 2.5 s for the 5 s period the driver sets
>>> up (8 interrupts in 20 s); with 0x80 it is 4 in 20 s. The clocksource on that board
>>> keeps real time, so the factor of two is in the watchdog counter itself.
>>>
>>
>> Not knowing anything about this board / CPU, I asked AI (Gemini Neon) to
>> evaluate it. Below is its answer. Please have a look, especially at the
>> suggested follow-ups at the end.
> 
> Thanks for digging into it, the eclock question is a fair one.
> 
> On this board the reported clock is right, and two things show it
> independently of the watchdog. The 8250 divisor is computed from the
> same octeon_get_io_clock_rate() (300 MHz), and the console runs at a
> real 115200 that the host decodes; with a clock off by two it would be
> garbage. And the printk timestamps of console-bound lines match their
> length at 115200 to within a few percent, so the CvmCount clocksource
> at 300 MHz keeps real time.
> 
> Against that time base, with the unpatched driver (granularity 5 s)
> the watchdog interrupt comes every 2.5 s, 8 in 20 s, which is the
> 24 per minute case in your list. With 0x80 it is 4 in 20 s. The CNT
> field read back while it runs drops by about 2343750 per second,
> which is 300 MHz / 128.
> 
> On scope: OCTEON_CN30XX matches the CN3010 and CN3005 (0x000d02xx),
> not the CN3020, and the CN3010 is the only one of those I have. I'm
> happy to send a v2 that says it was measured on a CN3010 and spells
> out which parts OCTEON_CN30XX covers.
> 
> 

Please do.

Thanks,
Guenter

