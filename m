Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099885;
	b=XStVbeYUkPM1iqlIfnIzRPuThKGkSpdfvf83oqHXS+hpGgAFBtK58f9zUFDqODh4bDdb
	 2/Fv5Z/UpzmhxJLT1JfyWIWjydIdEp9V5hF30sAMntLQpun9/xfB/jOPV9Qb8do7JCwKS
	 wpQ2OpWqfLyp2kthQcE/GXlTT67aHTq2Uin3ZdCwfTVVHgOeWPoR009stUYAr6GpNCyvr
	 xKCRSZ7Wx/Kd7aAFdBCRYt4tXEDNOozBVh8Uquzh52vWyWNnSf5KKMj7K2EV/8rJyEbDB
	 8WRlqOM24rtCQMuaXk2O22GJm8i1gf4JOG1HktkVcCY9E6oKh7iCAxFt+1ze98HpRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099885;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=IozO8ouivF/uYN6Py82IrZ6fYK5L2uKz2JMr6ETXN04=;
	b=Emv2IEPEIFsHJ3Y1Am0Ey3SmPu0/Ob/+sv78EzvQ4/Kd11Wglbg/EmoTVi2chZIFh+f4
	 SCGpQh63UNkLzmx0GEfNWux4EyxWgRQcoJTBnWaQNoBZNJkQd91WfjfOcT63AFu57B+ki
	 84dEzgsIPe2rs1vhknhkzzahnr2XGRzXwb9DvB3TR1zi1Cg+A/oQ6lM9mcGQWjkZwfzmE
	 djddq6KYAp5sJn0ZS8H0o7iR2zMjF4UWDK22gccBq9RZfwq1Gaw45rRX+8XxyHC8O3+HG
	 prV8pguYM8HYq/DrmWCxEBI+PZVEs+5b/6hCHoGNJTXQwbhRA4Q2X+Xg1CAtI4Webew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vXvZWEcX;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C62F606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C62F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vXvZWEcX
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id cFPCxwAjhAR1icRm0xDu92; Sat, 12 Dec 2026 18:24:44 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRm0xuvYwI1BWcRm0xV9jc; Sat, 12 Dec 2026 18:24:44 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1d916c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=aiKwjS4p8Dza5YPuqxkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=IozO8ouivF/uYN6Py82IrZ6fYK5L2uKz2JMr6ETXN04=; b=vXvZWEcX1BKtFgm2BU+JLKp1hM
	noh7/W4izOzbyNW11kzfPYxvOsjHhISFPiOGpHkh4pGJrOHmMNU0lfxjUzO4x8F86jCcIf414jH48
	oGAJ43lVqITlMDlZpAFT71GWqj0Pa2T98ivFtCgveicIRv70V/Nchtr+MaOateyCt19YjPHqHPtKl
	dsBcvqBq2D9Zu4UB4TYhO6WeLWnAfPZGoZ0XylLeuD5Z5R+2EmhBQbUO14QovMVcVB9m7279C8oo4
	QN3KsP684/zemFxhQ2HBViAki1AZZO/8HqvcxKkUNLuAIdheLtwzJdlI2BU3IkQZRb8YqkuWxyd48
	hYy9pCAA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48490 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRlz-00000001jXr-49ll;
	Sat, 12 Dec 2026 23:54:44 +0530
Date: Sat, 12 Dec 2026 10:24:43 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v3 4/5] watchdog: orion: Use device_get_match_data()
Message-ID: <8b572c03-ac5d-4637-9699-1a498d32ff7f@roeck-us.net>
References: <20261211221604.263555-1-rosenp@gmail.com>
 <20261211221604.263555-5-rosenp@gmail.com>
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
In-Reply-To: <20261211221604.263555-5-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRlz-00000001jXr-49ll
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48490
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 52
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPZV2q2kMn161QOXAMI37e7AIWt+lVNI0iynW3TbBaIbrnJ0CQGfbBjAuLihvM3uQb7cWLuJK+u84Gb8u20U6NX6H0nfTtHiSwwe2gQ7c0n3wtsFsgvf
 +E+A1XioW+eRxkzauynEPP13lck9cxrjqpWXN0REaiUJn+2iDElFERvst6XqibK5/AIBdIiGF5G4oLGMIyOSI4a9YA9j5p1oihGQDbCp2vUM/DWb59SDOUG6

On Fri, Dec 11, 2026 at 02:16:03PM -0800, Rosen Penev wrote:
> Use device_get_match_data() to fetch the per-compatible data instead of
> open-coding an of_match_device() lookup, and replace the of_device.h
> include with property.h.
> 
> Also drop the fallback to the first match table entry. It was meant for
> the Orion5x and Dove board files that registered a plain "orion_wdt"
> platform device, but such a device has not probed since
> commit 92d4fc1a1f56 ("watchdog: orion: Introduce a SoC-specific RSTOUT
> mapping") made orion_wdt_get_regs() pick the RSTOUT mapping by
> compatible, which returns -ENODEV for a device without an OF node. The
> last of those board files went away in commit cfaa75f0c08f ("ARM:
> orion/dove/mv78xx0: remove all board files"), so the driver only binds
> through its OF match table, and every entry of it carries data.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
