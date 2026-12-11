Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965293;
	b=hMVn/meB641REGg1o31WOFxhccSM4+lBMD3IxjEyZiwK7uj2hqppe0gSM3qgSecWeY+5
	 emk+A/WGHeG0MprqsPbjMklNFjF+/eNtd07IaCzg0nfk1AExmmr/tbHe07jUR7C6akAq2
	 VI8oxwnDLxdIfCFzBEGcptySXKgW/E1Oa5+oi/NfZLFqaojV61V/IIiHUmapvwo+AdgH1
	 EnFrn7Z+1DW6RuqIiKsaxzu+8OVCu3KseavsceoWSuU7mLwBuDEGjCw1NEZjOa/VxNZsh
	 YWCRPUUdu+CS9IQMqWMY4nBgsw/iFXRZzonNKxbMluXPDY6tV3CN/S5qtWwFh/H7IKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965293;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/UKNq+gPKVnnqnfBKNUyWUWqetyw5TTNeQe12amZqn8=;
	b=TsGSjf1OqemHPoR4+NAiH55AWOTnN3gAVYhNmjUzMKTMobKN6uWV0lw/f+lXFC6N6u3o
	 A8H7l9310OBDOF1rEhmPyXVolmngamDKZRlHJ1+9S/hs1ljeyCWE+08bcT8PM+CzFcpwG
	 GrLWRjR1sJCxOLk+KtrV4nJwTzpIQKPle2JKXWINidg3LwrnU6dg2Seh+UAdvm63qhtw5
	 JaiXILdwVhOVEHszffJfkZHcXkTchqbPrueXF2lmnuBa9Kjb50mwNGRjY5YxVoKHuzviA
	 MZbplJvOrKK0J79kYjH0vmzcHo9K9buB51Ale9UsMAhvrrrJnYEU/5CZBVuYQu386Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoXlhtYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DEF606A31D
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 05:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoXlhtYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B771F0093B;
	Fri, 11 Dec 2026 05:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965292;
	bh=/UKNq+gPKVnnqnfBKNUyWUWqetyw5TTNeQe12amZqn8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VoXlhtYCOPlnmeIM2APbLnQlqCHYpNyo06jQajb31dQuQcxtD4eqkhE5nz9pIepAh
	 rpPuAWk3t2bKsIuIcEHXtJqv7EC22RdbgUVarMhL/f/FyoC5q5EtdoZALGGuU9JE1x
	 IiTnRaUMm4+ApSW5A2WT9jGvfkcXzjwnrnoc3+gl+Bx+HfdhT/w8eJvXWhC+FMpoNn
	 Vybw44D9tuO1a7oNNb3tM7QR7riQ63kseZL7WAeCD9G7yhCcPEmdwFLyRMnkigqsVD
	 LQfGEIsbLJKDoJFUSQFGbNL0vWC58bwE7cvyJ91ENyWcLuZ4BMHdxci9t0o9qvy9Xn
	 0ud+UOEiFXupQ==
Message-ID: <dd0b232b-db70-45b6-8fe7-0da85e51304e@kernel.org>
Date: Fri, 11 Dec 2026 14:01:27 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: cleanup struct ata_queued_cmd
To: Dmitry Antipov <dmantipov@yandex.ru>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org
References: <20261210135543.3610001-1-dmantipov@yandex.ru>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261210135543.3610001-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:55, Dmitry Antipov wrote:
> Since the last user of 'sgent' field goes away in commit ff8072d589dc
> ("ata: libata: remove references to non-existing error_handler()"),
> remove this leftover from 'struct ata_queued_cmd'. Alongside with
> converting 'flags' to 'unsigned int' (which is pretty enough to hold
> all existing ATA_QCFLAG values), this shrinks 'struct ata_queued_cmd'
> by 40 bytes (including implicit 4-byte padding as noticed by pahole).
> Adjust format specifier in pata_macio_qc_prep() to match type as well.
> 
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
