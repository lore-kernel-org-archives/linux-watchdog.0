Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857574;
	b=rWnYwML+Eeh1C/dEqDNmA4P9E70WHS80RsWEO2irwpoQCfUyoa5jn78o9+hW37u4qXHB
	 jTRu8VmPVcdKonH7qYGIcK6HC+Qn2bBHFFyZ5TwiyI8tV4nXiWImTg0lhIpEWHE+/H8M6
	 Kh2PfvrnTUPiKZencQe8q3yHVGZUELN0UvMLgCdqwu4Rxm7h5crPRmJ4BG1P+bRzZsbQ6
	 rje27Q16qUDaFOk1mrqG2pDsaSIIVs2eUp6wvUmmwA0o8q9+zsiGQVGEJoMxr6wkIt5Xm
	 kUPF/TomSKE3UtnPNg18AMxLW6aXAa8bkIGlWYkeJco+MwvUSpcCcfmCZ3IyrESH1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857574;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=uGJLBiJuMK0WQW6gBEJ2HrtkEnvLaagZnTMWT6QN1iQ=;
	b=08VwY5bOKTeomYlb0tEbjFAO87W2K5vE3Bye8BjYkZBdKneELvXQhfB9Kq/V+SQ3t7KE
	 caWf28pLBnvIQCNQhK4baSyLiQ7HP4rBRoDRCdhdyMADng6ZohPnjkG4gVbp0CzhNvvbY
	 e4o49wsPQIcmjC5dOYEE6Dt+Rf4y8f3vt4cIpJXJpwp0yO2BcyeupOQmRceJeN7lH7/lv
	 Ot54Xs7E4F6svKUckMrfgR6QgN5AvdJUoxWi6GI0xeWC94iYPhB9C3q+N9Dfc4F/Ayibe
	 GEcPzJbI+tKxSMvxPfEknMIRryr5LVbZFB0+Bpex0eZNz1l+yU+6HCyQT115Kr5ayJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HTdfUG9s;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C7D606A31D
	for <linux-watchdog@vger.kernel.org>; Wed,  9 Dec 2026 23:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HTdfUG9s
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id bNbTxbyWyyb4YbQjlx8paj; Wed, 09 Dec 2026 23:06:13 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bQjlxhFnaxnYNbQjlxzBFP; Wed, 09 Dec 2026 23:06:13 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b19dee5
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=19LGu1EhzinxdakG6poA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uGJLBiJuMK0WQW6gBEJ2HrtkEnvLaagZnTMWT6QN1iQ=; b=HTdfUG9s8m61DEs7kng6yNntf+
	YpkLAdXXoXQaCPpIjuExqsC4XqQfLMBf+WdCaDk/JXW8huNaWC1Nbdbk8yUuWl8EvT8e/GZg8HLBL
	QJNomLJlYIfq41i53ogyJH5y1fj4PVwl5ewFByvPYOmAh+x7ITkPDQIOji5qEqk2q1DvS0EuO6QlS
	QexIiscuLyU5BC1o0RyYPrM5kskVYa8h4O3403O9s4gEt7/HZnSlX3pnl9aDL+aGEEHXTdQmStjTk
	pPfoMLu+4ilubnBn74hy8M/0kyJxB37cLw6Aaop4oChwwheT52qAlGPRikYvWuR57TRqsDPgz9fhK
	arwQnLFg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57508 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbQjk-00000002hxt-3dXZ;
	Thu, 10 Dec 2026 04:36:12 +0530
Date: Wed, 9 Dec 2026 15:06:12 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Adam Banko <banko.adam@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] watchdog: sp5100_tco: Enable the timer on HP t630 Thin
 Client
Message-ID: <a9947a27-831f-44e8-9919-2224be7ed1de@roeck-us.net>
References: <20261209-sp5100-t630-quirk-v1-1-0b1c8c0ae13c@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-sp5100-t630-quirk-v1-1-0b1c8c0ae13c@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbQjk-00000002hxt-3dXZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57508
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPtLaXsTrSB+8+yVpuFqEJGRcvKwp0spCc0bHjXcr02nvmdO/0w+TNmaa5XJLC7+1kiut+e6vUl1lgMCPQoOgya+Kkcq0quOWYdPnaSlg1mm+ySh6VmM
 3MRkpou4XYPzwfY/brg656q5f1IjQSL7XaS2oF2a+PEXhbSOovC/j1D2rmOejvhjPnM9PyI8Lyi++TCoa0Q7TtYTlpBbN/g132BylQUzSS4wykqi9fYM2wbl

On Wed, Dec 09, 2026 at 10:58:06PM +0100, Adam Banko wrote:
> From: Adam Banko <banko.adam@gmail.com>
> 
> On the HP t630 Thin Client (AMD GX-420GI, family 15h model 60h, FCH
> SMBus controller 1022:790b rev 0x4a, BIOS M40 v01.17), the firmware
> leaves EFCH_PM_DECODEEN_WDT_TMREN (PMx00 bit 7) clear. The driver then
> uses the ACPI MMIO alias at 0xfed80b00, finds the WatchdogDisable bit
> set in the control register (WDTx00 = 0x00000008) and fails to probe
> with "Watchdog hardware is disabled".
> 
> As on the newer FCH handled by the efch_mmio path, this bit does more
> than enable decoding of EFCH_PM_WDT_ADDR: it also starts the timer.
> Setting it on this system (PMx00 0x77 -> 0xf7) clears WatchdogDisable
> (WDTx00 = 0x00000000), and the driver then probes and works. The
> documented enable is not enough: WatchDogOptions (PMx00[27:26]) is
> already 00b in the firmware state and the driver rewrites it, yet
> WatchdogDisable stays set through a full probe; only bit 7 clears it.
> The BKDG for family 15h models 60h-6fh (50742) documents the bit only as
> the decode enable for 0xfeb00000.
> 
> Setting the bit does not make EFCH_PM_WDT_ADDR usable on this system.
> The firmware assigns the register BAR of the integrated GPU (00:01.0,
> Wani [1002:9874]) to the same address, and the GPU, not the watchdog,
> answers there: with the bit set, reads of 0xfeb00000 and 0xfeb00004
> return constant values while the watchdog counts down.
> 
>   Memory at feb00000 (32-bit, non-prefetchable) [size=256K]
> 
> Add a DMI quirk for this system. When it matches and the ACPI MMIO alias
> is enabled (EFCH_PM_ISACONTROL_MMIOEN), set the bit if the firmware left
> it clear, and use only the alias. Read ISACONTROL before DECODEEN so
> that the alias address is known first. Other efch systems keep the
> current behaviour.
> 
> Tested on an HP t630:
> 
> - Probe with the firmware state: "Enabling watchdog timer", then "Using
>   0xfed80b00 for watchdog MMIO address", /dev/watchdog0 works.
> - Unload and reload: the bit is already set, the reload uses the alias
>   again.
> - echo c > /proc/sysrq-trigger with kernel.panic=0: the system resets,
>   bootstatus reports WDIOF_CARDRESET after the reboot.
> - With the bit set, amdgpu binds (register mmio base 0xFEB00000) and
>   initializes without errors, the watchdog keeps running, and the crash
>   test above still resets the system.
> 
> Link: https://lore.kernel.org/linux-watchdog/CADzV645QcOFzH7Nub9aSatxkM7No5vxf5r40EWGP4F+OpGqyPw@mail.gmail.com/
> Signed-off-by: Adam Banko <banko.adam@gmail.com>

Applied.

Thanks,
Guenter
