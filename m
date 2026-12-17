Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527557;
	b=OrH769StyI+uaOg7m3LkkgBxENYIguXUydWCj/Jcosxdku6ykyC25W9aPipluEA2sThF
	 CFMna4JJR1M7vGmyGZsOqulxPcp4cR0rK6INUQScR19SXeRPx2oemDnGoa53bETGv3sec
	 ZOIZJ/LLmPyTzxzVqhwxrSOSFqOX7rSTFeZrOjBSBcvwfnsZrvABaitNpt/niIXZNk67C
	 OPeWkIMeyRwqIQMwNVs498YvOqtAqTUJZgxMXQV4P1LfsbsIjOPVxLpkwP9UeT+WB6/TW
	 9MzVoWw80d9xpejf0G31+vrmb4VwONXrEnsJjuID5hpUt2h/t9jhm/dgCP1yY/znmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527557;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=+1OjQ8cJh4x7MbwnBJ9pczzzCR3UY6w8iOI4qxj9o8Q=;
	b=y5/W7dvOGdf1bJJnDXp1fSrox8T3XbIhe6SG07t429+z25clx4WsU+75kW760ReSlNdd
	 fDe38eD6NYIZaw0rF1My0kUysHdE7WcAX/HGHXjUg7vR7WND8KdYw9eIdf5H+ki3jEPdE
	 oibh7AT3OEb0qcluFfsR6l1DUSzyQC/bZgL4/pNXZl+SZxv40vXmr+6BOFjGfx4XX6yke
	 7cX504Lpu1Dr3ksY2cYFCc4/F+1WjF9oxAza3CoMFVaZRdXit5BDSPR9jlmNbnWFurNI5
	 FzpZUf+0nMC3ueO+bt8yRuNM+At3f8wZt3D+Y/9NmNnOuzC2c4CC1493YDgo98D01tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jN9lVMxp;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4D6606A329
	for <linux-watchdog@vger.kernel.org>; Thu, 17 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jN9lVMxp
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id eEpqxcX4rOOJneF1vxOiHJ; Thu, 17 Dec 2026 17:12:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eF1uxVgKSuGcDeF1uxAnTW; Thu, 17 Dec 2026 17:12:34 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b241803
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=LDBv8-xUAAAA:8
 a=EUspDBNiAAAA:8 a=_jlGtV7tAAAA:8 a=Jtc6Ns7svj0kFZak-FgA:9 a=CjuIK1q_8ugA:10
 a=DZeXCJrVpAJBw65Qk4Ds:22 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+1OjQ8cJh4x7MbwnBJ9pczzzCR3UY6w8iOI4qxj9o8Q=; b=jN9lVMxpmsZqhsQdwHFMKES6W9
	fAz6zcKp0QKbJri0A2UzzjlgJij68IzXViG7KDNShwYMljF9v0SpooDNu0uWdl34N+pBRufZMU65K
	JIUSdiTnGgpw7ixEfZ3lsBjw0oq3n4Xs0xV9ktSAlgncU5SG41MCyPi2aDY1O58/9EZxApmTnJ/Ml
	C3kuk+foDygS9bf/put7CyNYZedOpHnEOvKC8fQCJFoCFnt9v8vLomME+e0OnJ7fNFbVhfO5z50g1
	IR9FYy/Kg9MPVR6YTRM7q6Y+7jD6jmY2Jg6Qi0PTCUJI1K4sT4nap5CRgBP9J8utxvb5mdYf/FZpU
	TPJq8oug==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52228 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeF1u-00000002qEL-0Wco;
	Thu, 17 Dec 2026 22:42:34 +0530
Date: Thu, 17 Dec 2026 09:12:33 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car
 X5H support
Message-ID: <e6645eaf-eab9-453a-bbee-8c5ab91665c0@roeck-us.net>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeF1u-00000002qEL-0Wco
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52228
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 13
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDcNb3A+yqeIykBkiTiFfoCNdxvTjp0GjrEJ1kK2mfzcRTd/hlMv+1/KGCf9L1pky/lHhR2E/LRwKCJNCZ0GZfMOVhqpJLqb/Gk6UnACB5ZGVWfa3MHr
 cR/V7MaQNg0hTM4J1EAovktP5F+GR1ddS3v89mt+0E5K7G6JHH6/iOtiVZVOh+2UTgup93v4FGcr2sfLevKmAsu2QMdkal9h3z44MkBFr7AdeQ+NMnxxp1l3

On Thu, Dec 17, 2026 at 12:43:30PM +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. This instance
> utilizes 2 resets, but only 1 interrupt and clock.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply the patch after the upcoming commit window closes.

Thanks,
Guenter
