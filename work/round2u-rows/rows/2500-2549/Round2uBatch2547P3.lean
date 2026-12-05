import Round2uBatch2547Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2547G144 : Budget r2547Packed 2547 r2547Den 2304 16 1 := by decide +kernel
private theorem r2547G145 : Budget r2547Packed 2547 r2547Den 2320 16 1 := by decide +kernel
private theorem r2547G146 : Budget r2547Packed 2547 r2547Den 2336 16 1 := by decide +kernel
private theorem r2547G147 : Budget r2547Packed 2547 r2547Den 2352 16 1 := by decide +kernel
private theorem r2547G148 : Budget r2547Packed 2547 r2547Den 2368 16 1 := by decide +kernel
private theorem r2547G149 : Budget r2547Packed 2547 r2547Den 2384 16 22 := by decide +kernel
private theorem r2547G150 : Budget r2547Packed 2547 r2547Den 2400 16 22 := by decide +kernel
private theorem r2547G151 : Budget r2547Packed 2547 r2547Den 2416 16 15 := by decide +kernel
private theorem r2547G152 : Budget r2547Packed 2547 r2547Den 2432 16 7 := by decide +kernel
private theorem r2547G153 : Budget r2547Packed 2547 r2547Den 2448 16 10 := by decide +kernel
private theorem r2547G154 : Budget r2547Packed 2547 r2547Den 2464 16 11 := by decide +kernel
private theorem r2547G155 : Budget r2547Packed 2547 r2547Den 2480 16 14 := by decide +kernel
private theorem r2547G156 : Budget r2547Packed 2547 r2547Den 2496 16 21 := by decide +kernel
private theorem r2547G157 : Budget r2547Packed 2547 r2547Den 2512 16 39 := by decide +kernel
private theorem r2547G158 : Budget r2547Packed 2547 r2547Den 2528 16 132 := by decide +kernel
private theorem r2547G159 : Budget r2547Packed 2547 r2547Den 2544 16 37 := by decide +kernel
private theorem r2547G160 : Budget r2547Packed 2547 r2547Den 2560 16 29 := by decide +kernel
private theorem r2547G161 : Budget r2547Packed 2547 r2547Den 2576 16 26 := by decide +kernel
private theorem r2547G162 : Budget r2547Packed 2547 r2547Den 2592 16 52 := by decide +kernel
private theorem r2547G163 : Budget r2547Packed 2547 r2547Den 2608 16 37 := by decide +kernel
private theorem r2547G164 : Budget r2547Packed 2547 r2547Den 2624 16 67 := by decide +kernel
private theorem r2547G165 : Budget r2547Packed 2547 r2547Den 2640 16 88 := by decide +kernel
private theorem r2547G166 : Budget r2547Packed 2547 r2547Den 2656 16 68 := by decide +kernel
private theorem r2547G167 : Budget r2547Packed 2547 r2547Den 2672 16 90 := by decide +kernel
private theorem r2547G168 : Budget r2547Packed 2547 r2547Den 2688 16 3 := by decide +kernel
private theorem r2547G169 : Budget r2547Packed 2547 r2547Den 2704 4 0 := by decide +kernel
private theorem r2547S2304N32 : Budget r2547Packed 2547 r2547Den 2304 32 2 := @join r2547Packed 2547 r2547Den 2304 16 16 1 1 r2547G144 r2547G145
private theorem r2547S2336N32 : Budget r2547Packed 2547 r2547Den 2336 32 2 := @join r2547Packed 2547 r2547Den 2336 16 16 1 1 r2547G146 r2547G147
private theorem r2547S2368N32 : Budget r2547Packed 2547 r2547Den 2368 32 23 := @join r2547Packed 2547 r2547Den 2368 16 16 1 22 r2547G148 r2547G149
private theorem r2547S2400N32 : Budget r2547Packed 2547 r2547Den 2400 32 37 := @join r2547Packed 2547 r2547Den 2400 16 16 22 15 r2547G150 r2547G151
private theorem r2547S2432N32 : Budget r2547Packed 2547 r2547Den 2432 32 17 := @join r2547Packed 2547 r2547Den 2432 16 16 7 10 r2547G152 r2547G153
private theorem r2547S2464N32 : Budget r2547Packed 2547 r2547Den 2464 32 25 := @join r2547Packed 2547 r2547Den 2464 16 16 11 14 r2547G154 r2547G155
private theorem r2547S2496N32 : Budget r2547Packed 2547 r2547Den 2496 32 60 := @join r2547Packed 2547 r2547Den 2496 16 16 21 39 r2547G156 r2547G157
private theorem r2547S2528N32 : Budget r2547Packed 2547 r2547Den 2528 32 169 := @join r2547Packed 2547 r2547Den 2528 16 16 132 37 r2547G158 r2547G159
private theorem r2547S2560N32 : Budget r2547Packed 2547 r2547Den 2560 32 55 := @join r2547Packed 2547 r2547Den 2560 16 16 29 26 r2547G160 r2547G161
private theorem r2547S2592N32 : Budget r2547Packed 2547 r2547Den 2592 32 89 := @join r2547Packed 2547 r2547Den 2592 16 16 52 37 r2547G162 r2547G163
private theorem r2547S2624N32 : Budget r2547Packed 2547 r2547Den 2624 32 155 := @join r2547Packed 2547 r2547Den 2624 16 16 67 88 r2547G164 r2547G165
private theorem r2547S2656N32 : Budget r2547Packed 2547 r2547Den 2656 32 158 := @join r2547Packed 2547 r2547Den 2656 16 16 68 90 r2547G166 r2547G167
private theorem r2547S2688N20 : Budget r2547Packed 2547 r2547Den 2688 20 3 := @join r2547Packed 2547 r2547Den 2688 16 4 3 0 r2547G168 r2547G169
private theorem r2547S2304N64 : Budget r2547Packed 2547 r2547Den 2304 64 4 := @join r2547Packed 2547 r2547Den 2304 32 32 2 2 r2547S2304N32 r2547S2336N32
private theorem r2547S2368N64 : Budget r2547Packed 2547 r2547Den 2368 64 60 := @join r2547Packed 2547 r2547Den 2368 32 32 23 37 r2547S2368N32 r2547S2400N32
private theorem r2547S2432N64 : Budget r2547Packed 2547 r2547Den 2432 64 42 := @join r2547Packed 2547 r2547Den 2432 32 32 17 25 r2547S2432N32 r2547S2464N32
private theorem r2547S2496N64 : Budget r2547Packed 2547 r2547Den 2496 64 229 := @join r2547Packed 2547 r2547Den 2496 32 32 60 169 r2547S2496N32 r2547S2528N32
private theorem r2547S2560N64 : Budget r2547Packed 2547 r2547Den 2560 64 144 := @join r2547Packed 2547 r2547Den 2560 32 32 55 89 r2547S2560N32 r2547S2592N32
private theorem r2547S2624N64 : Budget r2547Packed 2547 r2547Den 2624 64 313 := @join r2547Packed 2547 r2547Den 2624 32 32 155 158 r2547S2624N32 r2547S2656N32
private theorem r2547S2304N128 : Budget r2547Packed 2547 r2547Den 2304 128 64 := @join r2547Packed 2547 r2547Den 2304 64 64 4 60 r2547S2304N64 r2547S2368N64
private theorem r2547S2432N128 : Budget r2547Packed 2547 r2547Den 2432 128 271 := @join r2547Packed 2547 r2547Den 2432 64 64 42 229 r2547S2432N64 r2547S2496N64
private theorem r2547S2560N128 : Budget r2547Packed 2547 r2547Den 2560 128 457 := @join r2547Packed 2547 r2547Den 2560 64 64 144 313 r2547S2560N64 r2547S2624N64
private theorem r2547S2304N256 : Budget r2547Packed 2547 r2547Den 2304 256 335 := @join r2547Packed 2547 r2547Den 2304 128 128 64 271 r2547S2304N128 r2547S2432N128
private theorem r2547S2560N148 : Budget r2547Packed 2547 r2547Den 2560 148 460 := @join r2547Packed 2547 r2547Den 2560 128 20 457 3 r2547S2560N128 r2547S2688N20
private theorem r2547S2304N404 : Budget r2547Packed 2547 r2547Den 2304 404 795 := @join r2547Packed 2547 r2547Den 2304 256 148 335 460 r2547S2304N256 r2547S2560N148
theorem r2547Part3 : Budget r2547Packed 2547 r2547Den 2304 404 795 := r2547S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
