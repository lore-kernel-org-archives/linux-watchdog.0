Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064930;
	b=G118xYOpZ0MIRecRXZrNAadRHxVcl2MyvxFbyFPKad5DQOoEGInGULJNpU0D1J1cQ9Tw
	 4GFWzM/wJSOZNcsT2L/pwoUF+wocpyxYZDhdb5B/ce8X1lV6QoQRD3bLfqm76TBg9hwV/
	 MlaOz7q4ocnqBnCXPQpsEQRY/5eX7jjAAHTz9Je8VVA6FmnY/ZcwUM37zbkrN2Yk4syYJ
	 JqTsJ2ciQsnIHf381u+n9G9I8OdAVnchXFmZmCXJTx4npeuQ4tUSJLj9wVcBslJbJT5I4
	 +y6khzP8SzQB9jy9dZZR7sg1ZMbehmxlBgqErncqK7DINhkaWRO5ZoNscSLA9j9Osmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064930;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=u/8OcVvX0OjzYq7YrDG/UYaux2U5b1fUGmWwOhqISQI=;
	b=LMkf0jtlDvssC3j8avd5BGuKxMFZelf8gVyhylA8Hj5uTVKDWsAPOK17/E1X/OzrUVu1
	 H6D7qUrHjBQ5m5KM3UvlIMokNu5qb8/zYACInFIQ9du39FrYKOxDJdS5KrT+6fh+5jAqU
	 8TJnkELkrWMBQYkIULtAOOOfhf/g9+lsDGVL7DoHPf4ptlcvQg8Kt5K56It0SRHSS4H4o
	 qWq7wrTCy1nsIfDdhZOj2p15wPeJP0Kt3o6n6NmUvXebxv1Dg+A7F0etskYqh/OBQmeoj
	 l9eFISVwT7zq8vNnDggo1AWjlrUFekzOcuasK5/LrMCwqHaXj9eX7leocFNHY111afg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=T+pXRcwe;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74CC606A325
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 08:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=T+pXRcwe
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id c4ubxuJybAR1icIgDxBfG3; Sat, 12 Dec 2026 08:42:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cIgCx9wz84QrncIgCxo866; Sat, 12 Dec 2026 08:42:09 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1d08e1
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=wN1EpSAOOSyyQQlABpMA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=u/8OcVvX0OjzYq7YrDG/UYaux2U5b1fUGmWwOhqISQI=; b=T+pXRcweNTD1
	rApWaANjRVmEu7gAHmf2/Jr91KWzZn+gvgxBA5mKHyQetTgcKOOEe0ch5R0oF5pvrUuv/18CicLmS
	7PwxTta/nXRsZL8ahdVcu8ZeEK7Ndss7u/jByaSHYYlhWc3xU3DIWh4+7atzydEtJS/wQByL0de5B
	M3moBmPgEAAmWtXhtqHiST6tzelUn6Sm9fGWSN8cELqU262bf9R3HnT5KrQHgSKG91sMPk44RzTGH
	I0QEl8hYu8rfdNVoWp8NQiYMavJS7o5j2spNUBr/yxPojpSvqP2WHAeEEwhFMz/l3Pd4sjTbU5Ksw
	aWd5mwm9jn4Mh0Xkp6OXDg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53896)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcIgC-00000001Yew-1FGH;
	Sat, 12 Dec 2026 14:12:08 +0530
Message-ID: <236a07aa-2903-4f3c-bf28-b0064c0fa02c@roeck-us.net>
Date: Sat, 12 Dec 2026 00:42:07 -0800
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
Subject: Re: [PATCH v3 1/6] watchdog: booke_wdt: do not reset 4xx boards when
 stopping the watchdog
To: Rosen Penev <rosenp@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Timur Tabi <timur@freescale.com>,
 Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org,
 stable@vger.kernel.org
References: <20261212044430.1401390-1-rosenp@gmail.com>
 <20261212044430.1401390-2-rosenp@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212044430.1401390-2-rosenp@gmail.com>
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
X-Exim-ID: 1xcIgC-00000001Yew-1FGH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53896
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFmM65zaX4+VS/IYaaHHT3HuYlJm2eVklPYiwPaqsG7jKDRabJV4okBlOkOj7W5+gF1g+WNB5nM9TkyFu/N1QpXRCCX6QlWErLQ3/iJKNudb5a3ltQE6
 bLBkI74nBf7ZwKvB1EPG3B/nf9m11l+LmSVgsUy6qddS8ixHUzJDDCIVebEwgAXw4LsK2JzWxgegpxOH2sgDYf6IXChbmMGu0SGoLlZZxWsAx6vvzoJZrPK4

On 12/11/26 20:44, Rosen Penev wrote:
> TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
> the watchdog by setting its period to 0. On e500 that selects the most
> significant time base bit, which practically never toggles. On 4xx, WP 0
> is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
> APM82181. Stopping the watchdog therefore resets the board right away.
> 
> On a Meraki MX60 (APM82181), a magic close from userspace
> 
>    ubus call system watchdog '{"magicclose": true, "stop": true}'
> 
> resets the board at once, and TSR[WRS] reports a chip reset forced by the
> watchdog after the reboot.
> 
> The 4xx watchdog cannot be stopped once it is started. Leave it running
> and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it
> before that, as the core's first ping comes half a heartbeat after the
> stop, however long ago the last ping was.
> 
> Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   drivers/watchdog/booke_wdt.c | 18 ++++++++++++++++--
>   1 file changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 1224d1737e87..e47427f35f67 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
>    *
>    * This function is called on each CPU.  It disables the watchdog on that CPU.
>    *
> - * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
> - * effectively disable the watchdog by setting its period to the maximum value.
> + * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
> + * we can effectively disable the watchdog by setting its period to the
> + * maximum value, which is period 0.
>    */
>   static void __booke_wdt_disable(void *data)
>   {
> @@ -180,6 +181,19 @@ static int booke_wdt_start(struct watchdog_device *wdog)
>   
>   static int booke_wdt_stop(struct watchdog_device *wdog)
>   {
> +	/*
> +	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
> +	 * the disable sequence resets the board within milliseconds. The
> +	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
> +	 * running and let the watchdog core ping it. Ping it now, as the
> +	 * core's first ping only comes half a heartbeat later.
> +	 */
> +	if (!IS_ENABLED(CONFIG_PPC_E500)) {

That is a dangerous assumption. The presence or absence of CONFIG_PPC_E500
does not mean that the board is (or isn't) a 4xx board. Also, this code
is really unrelated to 4xx: It blindly assumes that the watchdog can not
be stopped unless CONFIG_PPC_E500 is enabled, which is completely different
and broader than the claim in the patch description.

Guenter

> +		booke_wdt_ping(wdog);
> +		set_bit(WDOG_HW_RUNNING, &wdog->status);
> +		return 0;
> +	}
> +
>   	on_each_cpu(__booke_wdt_disable, NULL, 0);
>   	pr_debug("watchdog disabled\n");
>   

