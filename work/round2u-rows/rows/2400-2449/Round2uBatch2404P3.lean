import Round2uBatch2404Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2404G144 : Budget r2404Packed 2404 r2404Den 2304 16 1 := by decide +kernel
private theorem r2404G145 : Budget r2404Packed 2404 r2404Den 2320 16 1 := by decide +kernel
private theorem r2404G146 : Budget r2404Packed 2404 r2404Den 2336 16 1 := by decide +kernel
private theorem r2404G147 : Budget r2404Packed 2404 r2404Den 2352 16 1 := by decide +kernel
private theorem r2404G148 : Budget r2404Packed 2404 r2404Den 2368 16 1 := by decide +kernel
private theorem r2404G149 : Budget r2404Packed 2404 r2404Den 2384 16 22 := by decide +kernel
private theorem r2404G150 : Budget r2404Packed 2404 r2404Den 2400 16 16 := by decide +kernel
private theorem r2404G151 : Budget r2404Packed 2404 r2404Den 2416 16 8 := by decide +kernel
private theorem r2404G152 : Budget r2404Packed 2404 r2404Den 2432 16 15 := by decide +kernel
private theorem r2404G153 : Budget r2404Packed 2404 r2404Den 2448 16 6 := by decide +kernel
private theorem r2404G154 : Budget r2404Packed 2404 r2404Den 2464 16 10 := by decide +kernel
private theorem r2404G155 : Budget r2404Packed 2404 r2404Den 2480 16 8 := by decide +kernel
private theorem r2404G156 : Budget r2404Packed 2404 r2404Den 2496 16 5 := by decide +kernel
private theorem r2404G157 : Budget r2404Packed 2404 r2404Den 2512 16 10 := by decide +kernel
private theorem r2404G158 : Budget r2404Packed 2404 r2404Den 2528 16 12 := by decide +kernel
private theorem r2404G159 : Budget r2404Packed 2404 r2404Den 2544 16 11 := by decide +kernel
private theorem r2404G160 : Budget r2404Packed 2404 r2404Den 2560 16 25 := by decide +kernel
private theorem r2404G161 : Budget r2404Packed 2404 r2404Den 2576 16 19 := by decide +kernel
private theorem r2404G162 : Budget r2404Packed 2404 r2404Den 2592 16 26 := by decide +kernel
private theorem r2404G163 : Budget r2404Packed 2404 r2404Den 2608 16 13 := by decide +kernel
private theorem r2404G164 : Budget r2404Packed 2404 r2404Den 2624 16 39 := by decide +kernel
private theorem r2404G165 : Budget r2404Packed 2404 r2404Den 2640 16 74 := by decide +kernel
private theorem r2404G166 : Budget r2404Packed 2404 r2404Den 2656 16 65 := by decide +kernel
private theorem r2404G167 : Budget r2404Packed 2404 r2404Den 2672 16 35 := by decide +kernel
private theorem r2404G168 : Budget r2404Packed 2404 r2404Den 2688 16 2 := by decide +kernel
private theorem r2404G169 : Budget r2404Packed 2404 r2404Den 2704 4 0 := by decide +kernel
private theorem r2404S2304N32 : Budget r2404Packed 2404 r2404Den 2304 32 2 := @join r2404Packed 2404 r2404Den 2304 16 16 1 1 r2404G144 r2404G145
private theorem r2404S2336N32 : Budget r2404Packed 2404 r2404Den 2336 32 2 := @join r2404Packed 2404 r2404Den 2336 16 16 1 1 r2404G146 r2404G147
private theorem r2404S2368N32 : Budget r2404Packed 2404 r2404Den 2368 32 23 := @join r2404Packed 2404 r2404Den 2368 16 16 1 22 r2404G148 r2404G149
private theorem r2404S2400N32 : Budget r2404Packed 2404 r2404Den 2400 32 24 := @join r2404Packed 2404 r2404Den 2400 16 16 16 8 r2404G150 r2404G151
private theorem r2404S2432N32 : Budget r2404Packed 2404 r2404Den 2432 32 21 := @join r2404Packed 2404 r2404Den 2432 16 16 15 6 r2404G152 r2404G153
private theorem r2404S2464N32 : Budget r2404Packed 2404 r2404Den 2464 32 18 := @join r2404Packed 2404 r2404Den 2464 16 16 10 8 r2404G154 r2404G155
private theorem r2404S2496N32 : Budget r2404Packed 2404 r2404Den 2496 32 15 := @join r2404Packed 2404 r2404Den 2496 16 16 5 10 r2404G156 r2404G157
private theorem r2404S2528N32 : Budget r2404Packed 2404 r2404Den 2528 32 23 := @join r2404Packed 2404 r2404Den 2528 16 16 12 11 r2404G158 r2404G159
private theorem r2404S2560N32 : Budget r2404Packed 2404 r2404Den 2560 32 44 := @join r2404Packed 2404 r2404Den 2560 16 16 25 19 r2404G160 r2404G161
private theorem r2404S2592N32 : Budget r2404Packed 2404 r2404Den 2592 32 39 := @join r2404Packed 2404 r2404Den 2592 16 16 26 13 r2404G162 r2404G163
private theorem r2404S2624N32 : Budget r2404Packed 2404 r2404Den 2624 32 113 := @join r2404Packed 2404 r2404Den 2624 16 16 39 74 r2404G164 r2404G165
private theorem r2404S2656N32 : Budget r2404Packed 2404 r2404Den 2656 32 100 := @join r2404Packed 2404 r2404Den 2656 16 16 65 35 r2404G166 r2404G167
private theorem r2404S2688N20 : Budget r2404Packed 2404 r2404Den 2688 20 2 := @join r2404Packed 2404 r2404Den 2688 16 4 2 0 r2404G168 r2404G169
private theorem r2404S2304N64 : Budget r2404Packed 2404 r2404Den 2304 64 4 := @join r2404Packed 2404 r2404Den 2304 32 32 2 2 r2404S2304N32 r2404S2336N32
private theorem r2404S2368N64 : Budget r2404Packed 2404 r2404Den 2368 64 47 := @join r2404Packed 2404 r2404Den 2368 32 32 23 24 r2404S2368N32 r2404S2400N32
private theorem r2404S2432N64 : Budget r2404Packed 2404 r2404Den 2432 64 39 := @join r2404Packed 2404 r2404Den 2432 32 32 21 18 r2404S2432N32 r2404S2464N32
private theorem r2404S2496N64 : Budget r2404Packed 2404 r2404Den 2496 64 38 := @join r2404Packed 2404 r2404Den 2496 32 32 15 23 r2404S2496N32 r2404S2528N32
private theorem r2404S2560N64 : Budget r2404Packed 2404 r2404Den 2560 64 83 := @join r2404Packed 2404 r2404Den 2560 32 32 44 39 r2404S2560N32 r2404S2592N32
private theorem r2404S2624N64 : Budget r2404Packed 2404 r2404Den 2624 64 213 := @join r2404Packed 2404 r2404Den 2624 32 32 113 100 r2404S2624N32 r2404S2656N32
private theorem r2404S2304N128 : Budget r2404Packed 2404 r2404Den 2304 128 51 := @join r2404Packed 2404 r2404Den 2304 64 64 4 47 r2404S2304N64 r2404S2368N64
private theorem r2404S2432N128 : Budget r2404Packed 2404 r2404Den 2432 128 77 := @join r2404Packed 2404 r2404Den 2432 64 64 39 38 r2404S2432N64 r2404S2496N64
private theorem r2404S2560N128 : Budget r2404Packed 2404 r2404Den 2560 128 296 := @join r2404Packed 2404 r2404Den 2560 64 64 83 213 r2404S2560N64 r2404S2624N64
private theorem r2404S2304N256 : Budget r2404Packed 2404 r2404Den 2304 256 128 := @join r2404Packed 2404 r2404Den 2304 128 128 51 77 r2404S2304N128 r2404S2432N128
private theorem r2404S2560N148 : Budget r2404Packed 2404 r2404Den 2560 148 298 := @join r2404Packed 2404 r2404Den 2560 128 20 296 2 r2404S2560N128 r2404S2688N20
private theorem r2404S2304N404 : Budget r2404Packed 2404 r2404Den 2304 404 426 := @join r2404Packed 2404 r2404Den 2304 256 148 128 298 r2404S2304N256 r2404S2560N148
theorem r2404Part3 : Budget r2404Packed 2404 r2404Den 2304 404 426 := r2404S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
