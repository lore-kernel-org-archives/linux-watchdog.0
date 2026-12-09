Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777139;
	b=NY3m/hSVPpBy1a2elUpVqJtlsuWEwAevHd3zr5KAYhP0KgwXTQDqIXPIkMOrLn1ols8z
	 mceh2QFtFOFblIHSdOtbKs+dH6MBfsNX7stoObxqP5fMAsYv6ZN+SSSfPHi+z+NmyK+Px
	 vPEqc6BT3WLf9u9Ih4LcMhMs0GILEoLEvNx5fJpOqk5JOgCpUJ7tVIuGtlqusVjjmdo74
	 YdPFqBb3GwoTgxwUF4Ls5da+qKs+ddWjjDcAOEsjw8KO1gr1s39m6fej+cHWHvM0fAc2/
	 Egle11BUpraBDsFu2C+bFpfVR9z3bZhq1IUV79OCEZXyk0FkIiht7IQh11OigfI2Trw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777139;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Jg4tL/1ZnnTbzOlZuUmoyhEiqtMZEvn4oj2rHillC7U=;
	b=dvVV9RWInXegyz22JnXEvlkd429JZEBa5sCq6GGiFhxptONYj8IMDM9QzOYaI7vDrz1v
	 2UzLKKqX1kO3Y5B2Fr9BpEfK/kRk91T7N91kFgfuGzdBZPypMXY99D/WJU+W6/X9d3cqF
	 V28BlQZ1A9bXTaovg4Q8h+v/gaKWRlHx8EDSt3YCrcB1w10smSA05YQz/7/2i7xieTcj2
	 4vn+Ly3niurBPnJsP7IUpLTT5qp3Cyy+exDNIKYXFdD/SKodx+GK000YafH2/3TcA7+QN
	 pKlTg0ugoRVASqhIhyeGShWYSlo22GhDWdcexWOUQwdy88VGsJtcFmvcGSLRSJFEYkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5F7Y8U0E;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340DF606A31D
	for <linux-watchdog@vger.kernel.org>; Wed,  9 Dec 2026 00:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5F7Y8U0E
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id b2I9xEfUD4vCDb5oJxJWSi; Wed, 09 Dec 2026 00:45:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b5oIxeFk9XduOb5oJxnMDB; Wed, 09 Dec 2026 00:45:31 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b18a4ab
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=OuqTtZoEymCCJksy1nYA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Jg4tL/1ZnnTbzOlZuUmoyhEiqtMZEvn4oj2rHillC7U=; b=5F7Y8U0EVst9
	h+hJDImIApSVd4hgwWY6R7iGOSyn6WZbK+yLfSsMu6HRleft1XE0jznzpnXOvKq4+Op60OriZVjeW
	3hN2upWUAv+V7O1aRS22ZSozy+JgM8UpRVyMoMKywWfHQBCTc34enALSO5i6c9/+2Fy/Q6Hh2+N3f
	SCnq0VJiUBwu6Huwygm36tV/oJUu+E9yCdNVRKvCzCXE+5FiU6a7H67juPuqD+L43Cwdu0rruKPPE
	n1I1/+IQcIa5Z3iEY+/nLmHWmu/wK2TmEGof9RroQs0xKW+3FTSivRG3JFjAnDToXK8bUWuIaEUV8
	vmrQavKHoNN1luk+iGnvXQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54872)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb5oI-000000008Ev-34P6;
	Wed, 09 Dec 2026 06:15:30 +0530
Message-ID: <2bdaa32d-61df-44a7-9605-f1bcc849d218@roeck-us.net>
Date: Tue, 8 Dec 2026 16:45:29 -0800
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
Subject: Re: sp5100_tco: HP t630 (Family 15h, efch): BIOS leaves WatchdogTmrEn
 clear, 0xfeb00000 overlaps the GPU BAR
To: Adam <banko.adam@gmail.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-watchdog@vger.kernel.org
References: <CADzV645QcOFzH7Nub9aSatxkM7No5vxf5r40EWGP4F+OpGqyPw@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CADzV645QcOFzH7Nub9aSatxkM7No5vxf5r40EWGP4F+OpGqyPw@mail.gmail.com>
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
X-Exim-ID: 1xb5oI-000000008Ev-34P6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:54872
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKNI/Sm9ixqaNjhyzr0MiB2AYRqhfsy2VgRb45ZpBIuzFx3rb3yARkEyQTF3RGk7oZAGqcoK4JL53SPZ4gmRzCZIejXGhvx3X9qdjMQMJvdVmkYfz9VO
 QA2SJubRLc7hbxVs/HtvnLuJahdm1bLmfQ4uTzVKHDfwpuBHAUntZ0OCA5YhZMpBP2mP7bISr3D++rFvp4kZz0rYqb1uW4rkAS2vyc09qJZqmkHb5xmCsuLf

On 12/8/26 16:22, Adam wrote:
> Hi Guenter, Wim,
> 
> Before writing a patch I'd like to ask which direction you would
> accept for sp5100_tco on the HP t630 Thin Client.
> 
> Hardware: HP t630 Thin Client, BIOS M40 v01.17, AMD GX-420GI
> (family 0x15, model 0x60), FCH SMBus 1022:790b rev 0x4a, so the
> driver uses the efch layout.
> 
> Two things go wrong there with the stock driver:
> 
> 1. The BIOS leaves PMx00 bit 7 (WatchdogTmrEn) clear. The driver
>     then uses 0xfed80b00, and per the code it stops with "Watchdog
>     hardware is disabled" if WDTx00 bit 3 is set; I haven't captured
>     that log yet. With bit 7 set by hand (PMx00 0x77 -> 0xf7) the
>     driver finds the watchdog enabled and it works at 0xfed80b00: a
>     forced crash resets the box. BKDG 50742 only documents bit 7 as
>     a decode enable; unlike the family 17h PPRs you cited in 2020,
>     it has no note that bit 7 also enables the watchdog. So this
>     looks like the same behaviour on family 15h, without
>     documentation.
> 
> 2. With bit 7 set, the driver prefers 0xfeb00000, but the BIOS
>     places the integrated GPU's register BAR exactly there:
> 
>       feb00000-feb3ffff : 0000:00:01.0
> 
>     Nothing claims the BAR (amdgpu is blacklisted here, and it
>     doesn't request the region anyway), so request_mem_region()
>     succeeds and the driver maps the GPU's register BAR; its writes
>     would go to the GPU, not the watchdog. I tested the alias
>     instead of that path, to avoid writing GPU registers.
> 
> I have run this since late September (about ten weeks, 31 boots)
> with bit 7 set from userspace and a local patch that skips
> 0xfeb00000, which is clearly not upstreamable as is. Two options I
> see:
> 
> A) A DMI quirk for "HP t630 Thin Client", like the GA-78LMT-USB3
>     one (though unlike that one it would set bit 7): set bit 7 if
>     clear and use only 0xfed80b00.
> 

For whatever you do, its scope has to be limited to testable
configurations,  so using a DMI quirk is really your only option.

Guenter

> B) A generic check that skips 0xfeb00000 when it lies inside a PCI
>     BAR (so the alias stays the fallback otherwise), plus a DMI quirk
>     only for setting bit 7 on this board.
> 
> Would you take either of these, or would you rather not have the
> driver set bit 7 on family 15h at all? I can test on the t630 and
> send the patch.
> 
> Disclosure: most of the analysis of the driver and the AMD
> documentation, and most of this mail, came from Claude Opus 5.5.
> This is my first kernel contribution, and I trusted Claude on the
> details. What I can vouch for is my own box: the watchdog works
> there with the setup described above and has reset it after a
> forced crash. Please weigh the rest accordingly; I'm happy to run
> whatever tests help.
> 
> Thanks,
> Adam Banko

