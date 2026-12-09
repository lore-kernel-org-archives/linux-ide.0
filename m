Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835674;
	b=nPamLT854Ppf0r1K1dyK3qwakKo117pSkTcrIE6Thn9rdfC4eHTf7o0lVHTARx4mL4II
	 FTnM2ad9dRNN3vkoKFv7rxi2Q4EYr/V5HDnU8DLI6ll4zZsnlymNS8To6GH2dksv4bR/y
	 ygFG/oaScLwSv/dM8Ja+xLL3fg0e7CTCcukO5Y52jb7lXR6O1J5dVoIlB0Xi9jrlc2dZt
	 Qpxzl16FcwtJnYg8t1onXpyFlsEi4SWuDXFKKXN74fXpfNRHE6NJwRGuVf9R44lY1HLNO
	 8cwE4YFCaip/P/uC7Orct+3j+kKczW1cjJE7OZl799glECzVMDymdeMmwqCdA7jQrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gkP1GIpVcFfeu8KnD/VoZ80C9RYg4GMtDF2TMGjln5A=;
	b=OvimiA0ykBZqM2kaImdJ8XTbfcbQObTUbqIDzg5NDlI0ahyeCemDUOKJykjTWBx4UsAe
	 jkrxv3EqglCMf1jFkcqQdpUvXt8NjrmgEnwuWhoSbSn/f6Tkd0+bN7ZnZ0cT8kxRO/ZMi
	 Zo/fQw7UTLQi9xP0wspJzyH41rWf/fqfBZ2+eK3W3PJius5RWRsrOK1wpJRxDdfz7OXg7
	 jCCx1gybX1voHoay+lEBJxm6Xt1mJ13o/TiJZr4prfvxMAGTOLtumNxqHB4jhmOnELWxt
	 y9M329qglHiT5C9Bi3iq38+9xuA5M35q/s1VIqt89p8R9swI/oCPn+IgmXl+l4y3Ojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTtbNHb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F27606A33B;
	Wed,  9 Dec 2026 17:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTtbNHb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552B31F00936;
	Wed,  9 Dec 2026 17:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835673;
	bh=gkP1GIpVcFfeu8KnD/VoZ80C9RYg4GMtDF2TMGjln5A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YTtbNHb9cqVjz8EEgbrMHrapw/MKyRtWEeiRpBg4k3powtdDgBbq8yJF1PvEOpwuf
	 wx66m0CZgDUOWtMSJZxRNs/s7SUFKSXCWhqu7GKzORo5w019aCIEfUFKwcpWMXe0F5
	 Amy2FDAWZzRl7BDqozm40np1+VviXS6uQxmDl7TgEn3R17KWgMz4nndypJ2Xf49XCx
	 ZLILipNWbsGsXt9VzdfAw+LwCi/aFgAv1rAdN36nO+Ocp3nKG98QuDj+wIOR8rW2HU
	 gIh5VNA71QySPJuEaq3LzD2dwv6cvYP8pwOBKXUKMGTQbczv9kW9ph/5bveh44Pf4T
	 gTD1OxsGiFpaw==
Date: Wed, 9 Dec 2026 18:01:10 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>, stable@vger.kernel.org,
	linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ata: pata_parport: fix FIFO drain to read 4 bytes at a
 time
Message-ID: <axmJVt8xEudarWUY@ryzen>
References: <20261205063914.2524991-1-praneethb2002@gmail.com>
 <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>

On Wed, Dec 09, 2026 at 02:19:39PM +0100, Geert Uytterhoeven wrote:
> > @@ -308,10 +308,14 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
> >
> >         ap = qc->ap;
> >         pi = ap->host->private_data;
> > -       /* Drain up to 64K of data before we give up this recovery method */
> > +       /*
> > +        * Drain up to 64K of data before we give up this recovery method.
> > +        * Read 4 bytes at a time: some protocol drivers (kbic) require
> > +        * count to be a multiple of 4.
> > +        */
> >         for (count = 0; (pata_parport_check_status(ap) & ATA_DRQ)
> > -                                               && count < 65536; count += 2) {
> > -               pi->proto->read_block(pi, junk, 2);
> > +                                               && count < 65536; count += 4) {
> 
> += sizeof(junk)
> 
> > +               pi->proto->read_block(pi, (char *)&junk, 4);
> 
> sizeof(junk)
> 
> >         }
> >
> >         if (count)

Geert,

I update the commit with you suggestion:
https://git.kernel.org/pub/scm/linux/kernel/git/libata/linux.git/commit/?h=for-7.5&id=2e200c786b9a65718ce85ea19be34c81d3cb5bec


Kind regards,
Niklas
