Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120918;
	b=Gd1x7GjJ8AI1kgq9bRUQcw9iQ1Oh37D49m5UztlpH/blda3gfPipkKzgUMZDxZbN9CVE
	 AwGKUxPtWsCxcTUwbE6M/1Me8GfPTWV9jZb0JJYPuZgMsc7pgRFU8n/y+qfpRwD5GSy+0
	 gFYiX8Us/uvMQ4olFhwRYC1CycA/REJOJUpkOj7m0qhb+Gl5EAereTKGrsS4VxPRc5aF4
	 OvEfezBm/wf9YbYeie/gUynVXA33BvCHRJznbXT6cJMNZF2K7stVJEhueQm9PF6/9NSef
	 9NVfTQ6IwdbTKDexcsNqxf2f4BgWE6shOvxY+qVMEh8YOvhWuxpxhmiNE+j3HKEu4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120918;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=9HXabTrG9yMGhlW1yhWUAE2s6psJ3uVwTSH5Kgu2Yg8=;
	b=rRtZhbP0RFL1wN0IqMLymt/0tVxvSJfuVm8nJ04ZLFpl4sz/oHP1h3+QvJQWxA7p0/JE
	 KcryqlDDg3ogyRSa8syOIt4Z4uv850zC2v3e754AKxnv/YTsN62Z9+fEnBU7iCtS1YOsI
	 aCCZ4k81VZJ4+IN/gMrzyrna+Fs9137G8ASIcTEsLi0qBdY1MqgJYLlwSLsmFqv7DGdjv
	 1fH8lp+OXqFOMT92j0q8hz4P+cRaBjJ+xS9m0t8mZsMmySIRLoXwmB9oEuukBDgOKzBB5
	 xAFwSkGfXHGcXkbveXPE4EghbPVcG8jdvnKM7A4fy2uI7sshXK82ajtfe31J6S16Rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=t8ASKiv1;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79183606A327
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 00:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79183606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=t8ASKiv1
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cQTDxeGfP4vCDcXFExrFQK; Sun, 13 Dec 2026 00:15:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cXFDx1VVqZHbucXFExgBBW; Sun, 13 Dec 2026 00:15:16 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1de394
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=PofIh8hO01kFWyy-:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=HB3ulUc76-aEOUHH9ioA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=9HXabTrG9yMGhlW1yhWUAE2s6psJ3uVwTSH5Kgu2Yg8=; b=t8ASKiv1A3tW
	AeYljHxBG01Q8FWWdrVgsraev/6zYa17Rg2b8M69bGG3ra5nVpXilgOHPMk9R6C/WIeINmu22mtFU
	R22nAyZSxREmi4fkGSg8bDogBDLmPZvZHqvwS3ltnoXLsZ50KOh/tZT/+5KKMWBOthAauiyRvStlY
	8j+1IjuSvyWzqp83BBRXd6XwqEhK5+eR1gzBw89dt8p1n+LQfNPTZr2Y+Ztu9X+hpsTjJjVebkwNR
	PbGYs5Umyv+GpE2s4Zyrk6T8qBOBMiGIIDUz5M11kvTBMztwoUY0zSEEDzVl3FsI8IdBNiVRvH+xP
	E3cSLOc1siWSzcXAzlZeFA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41546)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcXFD-000000002Jm-3CNf;
	Sun, 13 Dec 2026 05:45:15 +0530
Message-ID: <2b0cbb5c-b889-4c1d-ac06-64840b01e5bf@roeck-us.net>
Date: Sat, 12 Dec 2026 16:15:15 -0800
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
Subject: Re: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to
 update the watchdog
To: sashiko-reviews@lists.linux.dev, Rosen Penev <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-5-rosenp@gmail.com> <sashiko-outbox-266125@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-266125@kernel.org>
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
X-Exim-ID: 1xcXFD-000000002Jm-3CNf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:41546
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGV/nIUPY12U44lpeAQyQKKMfLbEpEq3gPyGWKxm9NA+rp6wSrvcYnnjZ2Ng1LSMIdFC3QTDCZt/4cWiDQ2znjSRRIM+tZLem1SNzhb/3dtOhMjZ6ius
 FyzXAm3ScZfbYgGnjz0BqpEunuqJFyULMxGyCC23Fwloei6EfVM2jp3NyOywp7a22ruQt7pBOXphbLlPmqlwECmu8daywiIAdEfa4VtASSmrfg2bjXJrVig8

On 12/12/26 15:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: booke_wdt: missing Fixes trailers for non-waiting
>    on_each_cpu()
> --
> 
> commit d592d6800c8d91ed16b99bde557484d4047a48a9
> Author: Rosen Penev <rosenp@gmail.com>
> 
>> watchdog: booke_wdt: wait for the other CPUs to update the watchdog
>>
>> The driver sets up, pings and stops the watchdog on all CPUs with
>> on_each_cpu(), but does not wait for the other CPUs. When the module is
>> unloaded, it can be freed while another CPU has yet to run the function
>> that stops the watchdog there, and start, stop and timeout changes can
>> return before every CPU has them.
>>
>> All callers can sleep, so wait for all CPUs.
>>
>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> 
> [Severity: Low]
> This fixes a module-unload use-after-free and incomplete cross-CPU watchdog
> updates from non-waiting on_each_cpu() calls.  Should this include Fixes:
> tags for the commits that introduced them?
> 
>    Fixes: f172ddc61ad7 ("[WATCHDOG] Fix booke_wdt.c on MPC85xx SMP system's")
>    Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
>    Fixes: 6ae98ed186cb ("watchdog: Propagate Book E WDT period changes to all cores")
> 

I'll add that. No need to resend.

Thanks,
Guenter

