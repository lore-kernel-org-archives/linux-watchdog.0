Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168430;
	b=VSZdu/F5eetEgkyq6szxtyx85b+1I04/EGprD5Suf6Kl0yjZNmj9KOPqgfevCIxVAy52
	 1uU/pjBko2V7LrcjmlxHEC6vjnqoupp/dUy+juz/y7lxnAUOdNO3LdE+TzLACqBc4fqng
	 nujIhC7LIEaQhLpJ2eaMVRWq14+10qiZuSyzPP729T/89HXbTS+5IaGB5Ivx60syL9fi4
	 VzPlGT3qRVCux7ltTmsWVZZasb2pZBjykM7nxdn2iS4k0LbHJtJD0oYESdvovkItAL3bo
	 8//cnx3QfYHHDozZY4Xd6S1cTzhc6x+EuZmF19Ik5TQiNN1vKYqQEqgjLl3OWygsyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168430;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=;
	b=13vkmb2sZt3h/yX1odTDPjLgWv9uCME9GVZc7FDLUAH774sObdICD2jYkRpX/9k44YOu
	 2D6ULwWC/ijw/djBKAY9ZBsDraanMj+Bjv/OIX2gjMohsFfmZTLhLJzHILtNFK9K4Xpe0
	 +lBHM/G5q7zPoUQaRxVAWkEqDsWbBqk2OW12YiD4Xex6UDN4BYIcbfXGxljw9cALl4AP7
	 jYjiKfTMVlFoSZmO1xuxpvkDZkR6NLXYXeLAKemr+jg6dS02fHYEQHAM3cJanX+wSx2K/
	 /ZHibcwqkcKv75VYw80iuGJnV0cJh/uWQMbW4wjH67YieNryev/mxzkQ8lmXJQrGGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9F7606A31A
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 23:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id YSXaxarPoVK9UYXSXx8CmW; Tue, 01 Dec 2026 23:40:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSWxih4ApcaYYXSWxVa0V; Tue, 01 Dec 2026 23:40:28 +0000
X-Authority-Analysis: v=2.4 cv=N7IpF39B c=1 sm=1 tr=0 ts=6b0f5aed
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=zkqkiKoCPh49ZjRIWbMA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=; b=n1tUQSxnAvlv
	OIVc9M77L6Cs8lN/3oEj+ShI9IpyDhSF/yvYxep+/qq7kn1KHHSb8QtoR2gxPVDq/04HZ3bd6zyiX
	r64JklhMoMTphMLqQMYinYezIy9jHwx5LfvWtaWb4PMia4y25hh7c0EnS5yKpTwpL5pCeALMW/o0a
	gDnZaRWlSNB3oR4PHLRRACOim4HCtSP0ksPle+3YxwCWGEhzfvABOp6XIF4rAHOOsfyqNsJ65+Qz1
	6Bsy7KgHI/Q5wR3dM2VrS4AnTay8fLi9iKesiOwZQtfzrjpYjsOiGB23QRWe/L0AyHi3bwdbhUBpq
	UBNR+eeHxtoVHhvYGgVlqA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60332 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXST-000000035DT-1tDc;
	Wed, 02 Dec 2026 05:10:25 +0530
Date: Tue, 1 Dec 2026 15:40:24 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: watchdog: maxim,max63xx: Add
 wdi-gpios
Message-ID: <a975d731-fc45-412a-acb2-202361a91ea9@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXST-000000035DT-1tDc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60332
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 40
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKoJE50G8rGS26p4p4aZ87+TZPM/CSvI4sMIlKn91n35GcI8nhFGVFUHHBUDJbzDw6EfHhF7TPXnTD4vo5nnDFUttQ8GoHoGNsOgMUL1xYiYh+CCqdpR
 Bnv7EWoRTStjLb0rB+fyLm+pxBpECdjk2TmaF8fq9CxCyxXZVg8ITvpKOXEJCp6NlyP1RxkGF1E6YJC6PIF8u8sXoLOafUjp0sFHabnaUbQUEbBWIR2x6sCw

On Tue, Nov 24, 2026 at 06:01:16AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards only the SET pins of the watchdog are mapped to the
> register, and its WDI (watchdog input) pin is connected to a GPIO. The
> CZ.NIC Turris 1.x routers are wired this way.
> 
> Add an optional wdi-gpios property for that GPIO.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: rename gpios to wdi-gpios, reword the description]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied.

Thanks,
Guenter
