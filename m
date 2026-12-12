Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096913;
	b=4Jy2UUn91SThxR0zYZieTCKsImS18weQwOlgtbjciXFJFbURGr75TjDmtXnyq6Wn3ww9
	 yvEZxk+FyqYOLO5eUKAO2TqcIhitliTLlyR1M60wDMaYXkpdN5fVCT8sDLOzqvfE3cNOo
	 +/KJuutFCZedyFZtJoXVhK/WcOzNQjSKWT3CsEY9l19056Qo4OOjktszO09c2JIiQDUq3
	 BjytCTH2vRVW3mdIHB6flt/Ou9a94h1BhHCe0iRkGMbjHHnzh7CsfI/nzccNg9hK4C/FK
	 C3/TqeUuYCt1QgMfgujYoTCmnGEySbENO1wHIdyln7gt3EKGlHxKBx1CUxoPS3yprvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096913;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=DFhrEbVkvPIJbvAYwXGyGPhvdAwzNy0T9LaCHpjG9HY=;
	b=WgUCvsWUmK+85XfP6QTnNJNgnj5bFjPtmzhTtFHG8KZd7YfV8gEHcr326ZZ7vhkAyebG
	 j7FI1dGDjEoch82A6GOGewaygJPbDtZYsvewhPXgEoCVnSkeyjuRFHK6/SaWNaEYTEuOo
	 Q3GT/Ort9lCuadKtsZDW8qxMssFj2ENsGBj83qz9sJfdyVSkOFBrjRM6kwHrXPQJO+bal
	 EOUMcXuBVpdn0vwHJlds16iM0H8QK8YUiTm8yfKJpkvzC6+23Zsm8iEbAJJXhskn1gZHJ
	 7tBRVzD3ZUpnc5EcHpXl0JEi8ikXlKJfcP1Kr+OB5T4ZEOuPitbKmqT40UfazrZ5kSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=eLK7RSMp;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254E1606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 17:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=eLK7RSMp
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cCP5xawuyVK9UcR04xbkIZ; Sat, 12 Dec 2026 17:35:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cR03xvT5Mkya2cR04xFKDP; Sat, 12 Dec 2026 17:35:12 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1d85d0
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=bWzIaGWN7fK4ARayBSwA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=DFhrEbVkvPIJbvAYwXGyGPhvdAwzNy0T9LaCHpjG9HY=; b=eLK7RSMpsv0/
	HNg4F2vlHHmNTDEFnr2DeCWPlRQO3ghJoVelMn7QBY+300AmQ6guD9ZX1cTOtTq37YjG9zZaeXCRd
	Fo8wAjifVYkDUgdOEiMLoboNbVuawWlwmgdYsnKU4ey/+WYycUDerDYI+Ym29EerzZ+9n+j+lMT4D
	GXnXfHC/PqowQDK+RUFPAvV/mlqEqoXKWvalWgwaaui43U0ZBQYdc3+uPQcpqUhzRY/WTF0VxPYVK
	6Eo9xeZyPerRP1XV8wMaujOSJlkFXNgI0q/Uk+gX7PJDApYjOG2uaB7z4KrNY8JB6kD5GJ8skDrhA
	CuAZqmpw04W13GM9LCcPvA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34122)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcR03-00000001MBC-2ioX;
	Sat, 12 Dec 2026 23:05:11 +0530
Message-ID: <05e4fa38-4acb-4b21-b104-1184811b0b3a@roeck-us.net>
Date: Sat, 12 Dec 2026 09:35:10 -0800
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
Subject: Re: [PATCH v4 2/6] watchdog: booke_wdt: report resets forced by the
 watchdog
To: Rosen Penev <rosenp@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Kumar Gala <galak@kernel.crashing.org>,
 Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
References: <20261212094845.605218-1-rosenp@gmail.com>
 <20261212094845.605218-3-rosenp@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212094845.605218-3-rosenp@gmail.com>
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
X-Exim-ID: 1xcR03-00000001MBC-2ioX
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:34122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 42
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCjbzKzzdqqTuPkMEUJrymAL5Kp8RWX9oM1J8wniXD/rs3Dw6xIG1tqOxJDYWRodBEKYSdhe0+Em28i6rDcV35Vd/OK5TwCS6+vfWRdqrFDstNvLJplD
 noHrxRJY5R3Y/aJ8rxwgcI5aP1U2oSxEzu0QWEuLQDuuXrE0HUXW7OeAPwOPatgpmodYxxuEKjlplSInxCL22VGnTgJDbV2qVC1ulXWM1OQ2omtNfGR5dOAs

On 12/12/26 01:48, Rosen Penev wrote:
> TSR[WRS] records the type of reset the watchdog forced, but the driver
> does not report it, so userspace cannot tell a watchdog reset from a
> normal reboot. procd for example logs "Watchdog does not have CARDRESET
> support".
> 
> The field is only cleared by software. A normal reset through DBCR0
> leaves it alone, so on a Meraki MX60 (APM82181) TSR[WRS] still reported
> a watchdog reset after two clean reboots.
> 
> Set WDIOF_CARDRESET in bootstatus when TSR[WRS] is set, and clear it.
> TSR is per CPU, so check and clear it on every CPU. 64-bit Book3E clears
> TSR in init_thread_book3e() before the driver can read it, so do not
> claim WDIOF_CARDRESET there.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   drivers/watchdog/booke_wdt.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 993e811ff9d2..3565e7d55427 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -235,6 +235,21 @@ static struct watchdog_device booke_wdt_dev = {
>   	.min_timeout = 1,
>   };
>   
> +/*
> + * TSR[WRS] reports a reset forced by the watchdog. It is only cleared by
> + * software, so clear it to not report the same reset again after the next
> + * reboot.
> + */
> +static void __booke_wdt_clear_reset(void *data)
> +{
> +	unsigned long *reset = data;
> +
> +	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
> +		mtspr(SPRN_TSR, TSR_WRS(3));
> +		set_bit(0, reset);

Why set_bit() and not just "*reset = 1;" ? Or declare "reset" as
bool and use "*reset = true;" ?

Thanks,
Guenter

> +	}
> +}
> +
>   static void __exit booke_wdt_exit(void)
>   {
>   	watchdog_unregister_device(&booke_wdt_dev);
> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
>   
>   	pr_info("powerpc book-e watchdog driver loaded\n");
>   	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
> +
> +	/*
> +	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
> +	 * TSR is per CPU, so check all of them.
> +	 */
> +	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
> +		unsigned long reset = 0;
> +
> +		booke_wdt_info.options |= WDIOF_CARDRESET;
> +		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
> +		if (reset)
> +			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
> +	}
> +
>   	booke_wdt_set_timeout(&booke_wdt_dev,
>   			      period_to_sec(booke_wdt_period));
>   	watchdog_set_nowayout(&booke_wdt_dev, nowayout);

