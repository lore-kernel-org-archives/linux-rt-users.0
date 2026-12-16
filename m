Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444438;
	b=GCn6oAzTsVLnaFjGQHrpJPup8rQKAdPZtZYq1l2NSn7Tonel3xuZmZlNLxrYFFEl8G2c
	 MKx4laCKyCuzWx3vsuGt4t99GRYyGclJPXs0OeOtNKVsBN7trNfGeTfFXgu5iOJqA/fmS
	 ohL4fgUGTj15maXlm+iKu9iVuMxxgSp+5DzH4JzoJqNGYb4Y0/lcKsfCMSnqzVMuJw0Co
	 8obLu2uRtGoe5z3YYCpQ1cQPaQOhzlIc2UYnW59uXnqK0u6HYlSsjnCSFTPk+tEfP8o6T
	 x+mlFvjFqKj/ubamSNt/EL4rhwvCe5xPlmYbMEliQPzh6COg9MJcp09tQeOpjJvDa6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=oloNY4lifHysAoB2xdgYPw648o0YYc3JM14zeaAzCAc=;
	b=o+mu4Hv51KlX2j7CadiO22GvJQyQ85/Euc+PiG3CIZxB5EJtf6mzYSbzUM4t6Dj578Rc
	 TErqM886Rlc0l+n924YFCHxuRkduJfo158Vb0IJO0o4FtuueA6M0PjVFC7Zk+32+BtEY9
	 OJpYKZZWMMdPVmIOjHNcA4AUWDWETXuDyaLR5ijGlN3GsO1exwUcLbJztB5y3/Awi7nZn
	 KlqQ79iZYAQTaLa5bYwMMsyi/TkYytecH9cMYW54hq1rAF/d1kilUeRhPgUU6LCR6El7e
	 YWy+WMlGMLey/oRq5qIhgcsu6akv+qR1Wrw1QAViCm7SSIvIUP1hYXgsStgO8so0jCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrtpnsYr;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB47606A698
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB47606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrtpnsYr
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92110499585so18329116d6.0
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444433; x=1798049233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oloNY4lifHysAoB2xdgYPw648o0YYc3JM14zeaAzCAc=;
        b=XrtpnsYrTgrusac3NW/8UVBQORCeHAxDvYwKcCiw09t4/1vfe0qDcpQoqoL3Z2ZJTb
         hNT4b6LHmg6i4VaxuO6BtRyA8gu12jzf23alqSINc2ehrjc5f+K9n+ypMFx7KMNRxoV9
         wR5RmJmKFvKg8o2NNTZ+z0BsymN784++lVrr0VocXoouyfVok8c2+cQM884QWsako+uk
         Xcoi0Qe2iWxLYswBrxDnf6Dloj2uqdiE7c0jCV/x6bIk/bJjS3QCNZeyLwW2cP4yhrzu
         hQJOC9Fn1nXuhBTMHhq2I5gZMO6nIsz/lGFEnQnlgTfs+KhP0YSURtzWcp4PoF3oC8f/
         XopQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444433; x=1798049233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oloNY4lifHysAoB2xdgYPw648o0YYc3JM14zeaAzCAc=;
        b=Td6XB2mkJFQ/Df8qW713UroY57iBdeFIxAbABmKVzB2PUcNpe2o1FSQ7CQD31iNrS1
         BEsutVxRNzb6OVoaf3Yc8ZqcfMsbjc0T+CcycLbQqfZjnLyzLPZUbvvmlZRvRdq+KvEj
         7n93PxTaPpv/xjHLjLV7z45NBAVxBOXiJD9J1Q5xVVuJCO6opIcrJEFYr4Eg7Gj6HI5i
         wWGIXbxfLV5Pc8ZN9BYdOuJRAELjtPbzR7qXObEiXJ68w3iitU9AwCmUSE3mNRuvocs5
         sqPJH84aChhmFXtN2zcqrkJcNc9HzHWM1EPtDryISxIwl/v6bErN/gFX028jZ+q98EVp
         fvzA==
X-Gm-Message-State: AB4q+uHIJunwgPov3b+TQ6XaT7lSubk+uWxFpl56OLcgupsi8A2xdlTX
	itaem0XbaOi5ZBaEk5P5NCJuKa7CJ8SLjGlhArncV906hfZrU3T+HalzT8oN9g==
X-Gm-Gg: AZFdTZf8Zcri53Ouj5+vy3dCjyVkY7FRyITZysIcNiM6NgFOJGw1pTN0igtJDM3kkK4
	uiXUSvsgJcEE7YRe0jByFhNWiKH/sJwhGQkTgnB81Ny9XaHFjql+eHnxPAwpDkSsSfuKZxnf1ij
	NQ36+5OsLJAQ+VoRWSU1ng8elgSqzTal84//lMkvIqulk6TIwmoT2qbD0qKJzbnHlQVv34SJfZ/
	63lVCk/RTDXPTPImXIuemCm9hW/kdYHQ/9dsjiaSFpnHnD69YbPBkGBPM/e2OkK2tag9utGHK+Q
	cuqQb2E7p4U0q4WFbV4ON+9T9azWfpOLrj5xL461hoLFwwcSrlhbA2W1vD3gxe+exKDAdx66+QX
	ZX119S82CYBQI3p2ggkyiT0LdOuMR+lSzdLWBhgcLeoQUPe1xi9YzJgRZ9vFngFhE/AhvLfOHoh
	pWflOVW8mqsVztiWa0eH3ZgiMWLQwFq4Eg0IWTiIxBVOxGhtb2UqAnDc/mB9/2ON1zMOJMZiuxE
	PCk8wVeDt8vOd7WLszcoPr/Xp7v14E61qOFIWocjRz3JEbiZETdkszMdkkF/2bUbn3AV/A3VIMT
	zWFzsRLhs/ssyMiBV/wql+wArkBbMNEAWL4YK53Y5ZSR9Z3CmcpAoB/sI8ROe+Cn00J8oxPbOBc
	Wn86SJQDS/owwWBA409cRnOBf
X-Received: by 2002:ad4:5744:0:b0:923:c2b8:3c9e with SMTP id 6a1803df08f44-92435908ebbmr63091376d6.43.1797444432606;
        Wed, 16 Dec 2026 10:07:12 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:11 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 5/8] python-linux-procfs: Add a make test target
Date: Wed, 16 Dec 2026 13:06:49 -0500
Message-ID: <20261216180652.68092-5-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-6-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-6-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:06:01 -0500, Luke Yang wrote:
> python-linux-procfs: Add a make test target

Signed-off-by: John Kacur <jkacur@redhat.com>
