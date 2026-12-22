Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975846;
	b=5PojlNrDEZe9hfOt2U0dh8ZgxUL8bfOl1BzVmrM4hbHkUcobd/90TBWK9M5NcyEuTuZQ
	 dsm8VdC4YdofRpv8HK9z0BV9CB5rQIpDOojRyQ0Tio146cp2NcLacxW9RJ4rK8t+yptwQ
	 dSURcz805Sz9P5BOaUbd0rtMhjjXRE9iq8Ga6dKs3TLijg95/Ow+7tcJURhM6ZSurppoK
	 WjngxgDcCFKTqwDTPwYBWwOZAw80Z8ShLvpqw6kA+x/yqJVVoP2z7GREAmKtac6M4Pb/T
	 TzXbYlnf0gMvZ3okMzZiGmn9L4MZEOYEoXfydvb4Emfs/q3is9fisbd7gGNWZ+7ctKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975846;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jBhC95fmhbR+Cu3PQv69dt11oiaeymczeNLHaGvm4VI=;
	b=wauGji3WLta7c2YXVuvlWx3OVIao99QdWSoM/V+m8KEOoRqlSzxH97htl0j5Qo+ks+PK
	 UDeRosrJDgcyphty2DtwWVvVfA1PFO4LdpEKIoVqKtz2QG6IwiJtNsyQi0Y5yxm+xPNM8
	 APGIp3m1qptuYf8C3hmUOuw2N/TI0kGDANsoNtyO7KwNV0EL2yH6OlmirftxzLqpBnXv0
	 nFgOh3x38E10ZvEMYV/Hc97HmaO4tvydjVUzSMflCqfOC988hVRTqw1R6/gbcX6d4HRt3
	 1VILQh4x9gfSYYbMbPS4vtyhuAjFBsSoqKeUKGTT0yt+fcdIsByDwR3bblx2Z4iCLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="30Trz/qv";
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40713606A31A
	for <linux-watchdog@vger.kernel.org>; Tue, 22 Dec 2026 21:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40713606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=30Trz/qv
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id g4ybxWaFCyb4Yg7eKxqcjg; Tue, 22 Dec 2026 21:44:00 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g7eJxWhqrI1BWg7eJxP4CO; Tue, 22 Dec 2026 21:43:59 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b2aef1f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=oVv2jaH22y_blbX1:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=YuvlqMpquCi-NhsAbMgA:9 a=CjuIK1q_8ugA:10
 a=D2SkTF70-_n5gOfERQdM:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jBhC95fmhbR+Cu3PQv69dt11oiaeymczeNLHaGvm4VI=; b=30Trz/qv8a3U/proxaSj7KtRmo
	hcmgyf/+JCodEpYXdsv3DY0MUCii2qACKrrlkk4LK/XFak6yKuA6Plu9EZeuSkAoU6igIpxyl9/hn
	ex0rws22Ywaxm248ewBzM9QVB62UecD9CuHqb34k03qn2dskMEMwCtBX2SZiUxhKKKKQURDqTCow6
	Dq8Sr/NDB2g4bozROqeqhrDAumc/AUrZgrPhl5NeBLwNcg2CrFlDHP/hrZNWO0RVAB67P7F+g6ful
	a7VdUf5vHfe8tJd2lvvq8NEhWAeZxpaWvmslJU0+jUE+7nOmSBlPMfwpgHiF1rNbkbOZEyvXW1iQP
	+FfYayhA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55820 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg7eI-00000000JTn-3xyA;
	Wed, 23 Dec 2026 03:13:59 +0530
Date: Tue, 22 Dec 2026 13:43:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Lin Qiaojie <linqj@xiaopeng.com>, linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] watchdog: pcwd_pci: do not report a timeleft the card
 never sent
Message-ID: <2b2dc4b4-37bb-4d8e-bcc4-6b3ca5d7e080@roeck-us.net>
References: <20261220061012.1702953-1-liuc63@xiaopeng.com>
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
In-Reply-To: <20261220061012.1702953-1-liuc63@xiaopeng.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg7eI-00000000JTn-3xyA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:55820
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfERmGrYDwF2B+NcCP53roU0SM4trucQLOPgyvT2GZFY/njgmUF3+x0NsS+7vKUg5qbby5jgGkMnQVMeyca8y86llzGR9Y8PNm1QW2KU+XGfMCuvf/smm
 L4mYrdmaf+JbSrDnCDI/QznGR4W7iCCsqrSmft2+CvZqeenVpfLhgH8/RaHL2C+QEP2vihSD9gLGyJFIjD24eohOLkgh0leLQZuCwbkXpY32iPgH05Hlndza

On Sun, Dec 20, 2026 at 02:10:12PM +0800, Liu Chao wrote:
> pcipcwd_get_timeleft() builds the remaining time of the watchdog from the
> two bytes returned by the card:
> 
>     send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb);
> 
>     *time_left = (msb << 8) + lsb;
> 
> send_command() only fills in those bytes when the card answers and returns
> zero when it does not. The return value is ignored here, so the caller is
> handed a value built from two uninitialised stack variables.
> 
> Fail the request when the card did not answer, the way the temperature
> helper reports a device that cannot be read.
> 
> Fixes: 58b519f3e5e4 ("[WATCHDOG] add WDIOC_GETTIMELEFT ioctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

Have you observed this problem on real hardware ? If so, please provide
evidence. Otherwise, as I have mentioned several times before, please
refrain from sending patches for old watchdog drivers not using the
watchdog subsystem.

Thasnks,
Guenter

> ---
>  drivers/watchdog/pcwd_pci.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/watchdog/pcwd_pci.c b/drivers/watchdog/pcwd_pci.c
> index a489b426f2ba..451ccac5289c 100644
> --- a/drivers/watchdog/pcwd_pci.c
> +++ b/drivers/watchdog/pcwd_pci.c
> @@ -417,7 +417,8 @@ static int pcipcwd_get_timeleft(int *time_left)
>  
>  	/* Read the time that's left before rebooting */
>  	/* Note: if the board is not yet armed then we will read 0xFFFF */
> -	send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb);
> +	if (!send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb))
> +		return -EIO;
>  
>  	*time_left = (msb << 8) + lsb;
>  
> -- 
> 2.50.1
> 
